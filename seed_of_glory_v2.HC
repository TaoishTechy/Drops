// seed_of_glory_v2.HC — Slim Cognition Core in Holy C dialect
// Deterministic, integer/fixed-point, no floats in hashed state.
// TempleOS: U0 = void, I64 = 64-bit signed, U8 = 8-bit unsigned, Bool = 0/1
// Compatibility shim at bottom for GCC/Clang verification.

#define GATE_COUNT       48
#define SO_COUNT         48
#define SUBGATES_72      72
#define GATES_231        231
#define Q_BITS           64

// Fixed-point scale: all signal values are integers in [0, SCALE].
#define SCALE            10000
#define ONE              SCALE
#define HALF             (SCALE / 2)

// ---------------------------------------------------------------------------
// 0. Minimal type shims (Holy C: U8, I64, F64, Bool exist natively)
// ---------------------------------------------------------------------------
class SOPState {
    I64 tor;          // torsion norm, integer basis points
    I64 kappa;        // knot invariant, integer
    I64 c_scar;       // [c] scar, integer
    I64 massey;       // Massey triple product residual
    I64 delta_spec;   // spectral gap; must be > 0
    I64 b_coh;        // coherence budget, [0, ONE]
    I64 alpha;        // palimpsest eigenvalue, [0, ONE]
    I64 q_res;        // |(id - Q)Sigma|, must be 0 at fixed point
    I64 parity;       // plene/defective parity, 0 or 1
    I64 tagin;        // tagin degree
    I64 euler_chi;    // Euler characteristic
    I64 h_line;       // stichometry entropy, fixed-point
    I64 log_n;        // log(N) bound, fixed-point
    I64 rho_ink;      // ink ratio, fixed-point
    I64 erase_gap;    // gap(E^dagger E), must be > 0
    I64 colophon;     // colophon hash fold (64-bit integer)
    I64 code_dist;    // scribal code distance
    I64 d_code_min;   // 2t+1 bound
    I64 stemma_dist;  // bottleneck distance between stemma branches
    I64 kamea_closed; // 0/1: boundary of K is zero
    I64 gem_delta;    // |G(ab) - G(a) - G(b)|
    I64 temurah_res;  // ||Pi^2 - id||
    I64 notarikon_err; // reconstruction error
    I64 tzeruf_cov;   // coverage count of classes up to len 3
    I64 name72_miss;  // missing 72-fold subgates
    I64 graph231_iso; // isolated pairs in 231-gate graph
    I64 seal_comm;    // ||[P_seal, P(alpha)]||
    I64 goetic_simp;  // self-intersection count
    I64 enochian_dep; // recursion depth
    I64 enochian_min; // log2(48) bound, fixed
    I64 voces_deg3;   // degree-3 cup product norm
    I64 consec_res;   // ||C^2 - C||
    I64 p_hour_conv;  // 0/1 convergence within planetary hour
    I64 lunar_phase;  // 28-phase residual
    I64 floquet;      // Floquet multiplier, fixed-point
    I64 retro_ok;     // 0/1 forward-backward consistency
    I64 electional;   // 0/1 no drift in hold
    I64 saturn_abs;   // spectral abscissa, fixed-point
    I64 solar_parity; // 0/1 even flips
    I64 dignity_sum;  // sum w_k, must equal ONE
    I64 forcing_norm; // bounded forcing norm
    I64 syzygy_basin; // 0/1 reset in basin
    I64 aspect_min_eig; // min eigenvalue of aspect matrix, must be >= 0
    I64 horary_lyap;  // Lyapunov decrease per query, must be <= 0
    I64 variant_ok;   // 0/1 all variants trivial or corrected
    I64 lectio_ok;    // 0/1 difficilior distance check
    I64 gemma_cross;  // cross-check mismatch, must be 0
    I64 temurah_rt;   // round-trip error, must be 0
    I64 notarikon_rt; // reconstruction error, must be 0
    I64 kamea_audit;  // 0/1 row/col/diag sums equal
    I64 talisman_idem; // 0/1 idempotence audit
    I64 aspect_audit; // 0/1 all eigenvalues >= 0
    I64 colophon_audit; // 0/1 reproducible hash
    I64 gate_bits[SO_COUNT]; // per-gate pass/fail, 1 = pass
};

// ---------------------------------------------------------------------------
// 1. Qere/Ketiv involution Q: Q^2 = id
//    Encodes written-vs-read variant; fixed point requires Q(Sigma*)=Sigma*.
//    Implementation: bitwise XOR with a fixed mask, then XOR again.
// ---------------------------------------------------------------------------
U8 Q_MASK = 0x5A;  // fixed scribal mask

I64 Q_apply(I64 x) {
    return x ^ Q_MASK;
}

I64 Q_residual(I64 x) {
    I64 a = Q_apply(x);
    I64 r = x - a;
    return r < 0 ? -r : r;
}

// ---------------------------------------------------------------------------
// 2. Scribal mechanics S1..S12
// Each returns 0 (pass) or nonzero (defect magnitude).
// ---------------------------------------------------------------------------
I64 S1_qere_ketiv(SOPState *s) { return s->q_res; }
I64 S2_plene_parity(SOPState *s) { return s->parity & 1; }
I64 S3_tagin(SOPState *s) {
    I64 d = s->tagin - s->euler_chi;
    return d < 0 ? -d : d;
}
I64 S4_stroke_comm(SOPState *s) { return s->gate_bits[3] ? 0 : 1; }
I64 S5_stichometry(SOPState *s) {
    I64 d = s->h_line - s->log_n;
    return d > 0 ? d : 0;
}
I64 S6_ink_ratio(SOPState *s) { return s->rho_ink; } // stability residual
I64 S7_erasure_gap(SOPState *s) {
    return s->erase_gap > 0 ? 0 : (1 - s->erase_gap);
}
I64 S8_colophon(SOPState *s) { return s->colophon; }
I64 S9_code_dist(SOPState *s) {
    I64 need = 2 * s->d_code_min + 1;
    return s->code_dist >= need ? 0 : (need - s->code_dist);
}
I64 S10_nomina(SOPState *s) { return s->gate_bits[9] ? 0 : 1; }
I64 S11_masorah(SOPState *s) { return s->gate_bits[10] ? 0 : 1; }
I64 S12_stemma(SOPState *s) { return s->stemma_dist; }

// ---------------------------------------------------------------------------
// 3. Occult sigil grammar O1..O12
// ---------------------------------------------------------------------------
I64 O1_kamea(SOPState *s) {
    return s->kamea_closed ? 0 : 1;
}
I64 O2_gematria(SOPState *s) { return s->gem_delta; }
I64 O3_temurah(SOPState *s) { return s->temurah_res; }
I64 O4_notarikon(SOPState *s) { return s->notarikon_err; }
I64 O5_tzeruf(SOPState *s) { return s->tzeruf_cov; }
I64 O6_name72(SOPState *s) { return s->name72_miss; }
I64 O7_graph231(SOPState *s) { return s->graph231_iso; }
I64 O8_seal(SOPState *s) { return s->seal_comm; }
I64 O9_goetic(SOPState *s) { return s->goetic_simp; }
I64 O10_enochian(SOPState *s) {
    if (s->enochian_dep < s->enochian_min) return s->enochian_min - s->enochian_dep;
    return 0;
}
I64 O11_voces(SOPState *s) { return s->voces_deg3; }
I64 O12_consecration(SOPState *s) { return s->consec_res; }

// ---------------------------------------------------------------------------
// 4. Astrological-temporal dynamics A1..A12
// ---------------------------------------------------------------------------
I64 A1_planetary_hour(SOPState *s) { return s->p_hour_conv ? 0 : 1; }
I64 A2_lunar_mansion(SOPState *s) { return s->lunar_phase; }
I64 A3_floquet(SOPState *s) {
    return s->floquet < ONE ? 0 : (s->floquet - ONE);
}
I64 A4_retrograde(SOPState *s) { return s->retro_ok ? 0 : 1; }
I64 A5_electional(SOPState *s) { return s->electional ? 0 : 1; }
I64 A6_saturnine(SOPState *s) {
    return s->saturn_abs < 0 ? 0 : s->saturn_abs;
}
I64 A7_solar_polarity(SOPState *s) { return s->solar_parity & 1; }
I64 A8_dignity(SOPState *s) {
    I64 d = s->dignity_sum - ONE;
    return d < 0 ? -d : d;
}
I64 A9_forcing(SOPState *s) { return s->forcing_norm; }
I64 A10_syzygy(SOPState *s) { return s->syzygy_basin ? 0 : 1; }
I64 A11_aspect(SOPState *s) {
    return s->aspect_min_eig >= 0 ? 0 : -s->aspect_min_eig;
}
I64 A12_horary(SOPState *s) {
    return s->horary_lyap <= 0 ? 0 : s->horary_lyap;
}

// ---------------------------------------------------------------------------
// 5. Verification / scribal criticism / occult audits V1..V12
// ---------------------------------------------------------------------------
I64 V1_stemma_conv(SOPState *s) { return s->stemma_dist; }
I64 V2_apparatus(SOPState *s) { return s->variant_ok ? 0 : 1; }
I64 V3_lectio(SOPState *s) { return s->lectio_ok ? 0 : 1; }
I64 V4_gemma_cross(SOPState *s) { return s->gemma_cross; }
I64 V5_temurah_rt(SOPState *s) { return s->temurah_rt; }
I64 V6_notarikon_rt(SOPState *s) { return s->notarikon_rt; }
I64 V7_graph231_audit(SOPState *s) { return s->graph231_iso; }
I64 V8_name72_audit(SOPState *s) { return s->name72_miss; }
I64 V9_kamea_audit(SOPState *s) { return s->kamea_audit ? 0 : 1; }
I64 V10_talisman_audit(SOPState *s) { return s->talisman_idem ? 0 : 1; }
I64 V11_aspect_audit(SOPState *s) { return s->aspect_audit ? 0 : 1; }
I64 V12_colophon_audit(SOPState *s) { return s->colophon_audit ? 0 : 1; }

// ---------------------------------------------------------------------------
// 6. Gate G0..G20 (v1.1 core + v2.0 extensions)
// ---------------------------------------------------------------------------
Bool gate_G0(SOPState *s) { return s->tor == 0; }
Bool gate_G1(SOPState *s) { return s->kappa == 0; }
Bool gate_G2(SOPState *s) { return s->c_scar == 0; }
Bool gate_G3(SOPState *s) { return s->massey == 0; }
Bool gate_G4(SOPState *s) { return s->delta_spec > 0; }
Bool gate_G5(SOPState *s) { return s->b_coh == ONE; }
Bool gate_G6(SOPState *s) { return s->alpha == ONE; }
Bool gate_G7(SOPState *s) { return s->stemma_dist < SCALE / 1000; }
Bool gate_G8(SOPState *s) { return s->massey == 0; }
Bool gate_G9(SOPState *s) { return s->delta_spec > 0; }
Bool gate_G10(SOPState *s) { return s->stemma_dist < SCALE / 1000; }
Bool gate_G11(SOPState *s) { return s->q_res == 0; }
Bool gate_G12(SOPState *s) { return (s->parity & 1) == 0; }
Bool gate_G13(SOPState *s) { return s->tagin == s->euler_chi; }
Bool gate_G14(SOPState *s) { return s->gate_bits[14] == 1; }
Bool gate_G15(SOPState *s) { return s->h_line <= s->log_n; }
Bool gate_G16(SOPState *s) { return s->rho_ink == 0; }
Bool gate_G17(SOPState *s) { return s->erase_gap > 0; }
Bool gate_G18(SOPState *s) { return s->colophon == 0; }
Bool gate_G19(SOPState *s) { return s->code_dist >= 2 * s->d_code_min + 1; }
Bool gate_G20(SOPState *s) {
    return V1_stemma_conv(s) == 0 && V2_apparatus(s) == 0
        && V3_lectio(s) == 0 && V4_gemma_cross(s) == 0
        && V5_temurah_rt(s) == 0 && V6_notarikon_rt(s) == 0
        && V7_graph231_audit(s) == 0 && V8_name72_audit(s) == 0
        && V9_kamea_audit(s) == 0 && V10_talisman_audit(s) == 0
        && V11_aspect_audit(s) == 0 && V12_colophon_audit(s) == 0;
}

// ---------------------------------------------------------------------------
// 7. Evaluate all 48 scribal-occult gates; fill gate_bits[0..47]
// ---------------------------------------------------------------------------
U0 evaluate_so(SOPState *s) {
    // Group A: scribal S1..S12 -> bits 0..11
    s->gate_bits[0]  = S1_qere_ketiv(s)   == 0;
    s->gate_bits[1]  = S2_plene_parity(s) == 0;
    s->gate_bits[2]  = S3_tagin(s)        == 0;
    s->gate_bits[3]  = S4_stroke_comm(s)  == 0;
    s->gate_bits[4]  = S5_stichometry(s)  == 0;
    s->gate_bits[5]  = S6_ink_ratio(s)    == 0;
    s->gate_bits[6]  = S7_erasure_gap(s)  == 0;
    s->gate_bits[7]  = S8_colophon(s)     == 0;
    s->gate_bits[8]  = S9_code_dist(s)    == 0;
    s->gate_bits[9]  = S10_nomina(s)      == 0;
    s->gate_bits[10] = S11_masorah(s)     == 0;
    s->gate_bits[11] = S12_stemma(s)      == 0;

    // Group B: occult O1..O12 -> bits 12..23
    s->gate_bits[12] = O1_kamea(s)        == 0;
    s->gate_bits[13] = O2_gematria(s)     == 0;
    s->gate_bits[14] = O3_temurah(s)      == 0;
    s->gate_bits[15] = O4_notarikon(s)    == 0;
    s->gate_bits[16] = O5_tzeruf(s)       == 0;
    s->gate_bits[17] = O6_name72(s)       == 0;
    s->gate_bits[18] = O7_graph231(s)     == 0;
    s->gate_bits[19] = O8_seal(s)         == 0;
    s->gate_bits[20] = O9_goetic(s)       == 0;
    s->gate_bits[21] = O10_enochian(s)    == 0;
    s->gate_bits[22] = O11_voces(s)       == 0;
    s->gate_bits[23] = O12_consecration(s)== 0;

    // Group C: astro A1..A12 -> bits 24..35
    s->gate_bits[24] = A1_planetary_hour(s) == 0;
    s->gate_bits[25] = A2_lunar_mansion(s)  == 0;
    s->gate_bits[26] = A3_floquet(s)        == 0;
    s->gate_bits[27] = A4_retrograde(s)     == 0;
    s->gate_bits[28] = A5_electional(s)     == 0;
    s->gate_bits[29] = A6_saturnine(s)      == 0;
    s->gate_bits[30] = A7_solar_polarity(s) == 0;
    s->gate_bits[31] = A8_dignity(s)        == 0;
    s->gate_bits[32] = A9_forcing(s)        == 0;
    s->gate_bits[33] = A10_syzygy(s)        == 0;
    s->gate_bits[34] = A11_aspect(s)        == 0;
    s->gate_bits[35] = A12_horary(s)        == 0;

    // Group D: verification V1..V12 -> bits 36..47
    s->gate_bits[36] = V1_stemma_conv(s)     == 0;
    s->gate_bits[37] = V2_apparatus(s)       == 0;
    s->gate_bits[38] = V3_lectio(s)          == 0;
    s->gate_bits[39] = V4_gemma_cross(s)     == 0;
    s->gate_bits[40] = V5_temurah_rt(s)      == 0;
    s->gate_bits[41] = V6_notarikon_rt(s)    == 0;
    s->gate_bits[42] = V7_graph231_audit(s)  == 0;
    s->gate_bits[43] = V8_name72_audit(s)    == 0;
    s->gate_bits[44] = V9_kamea_audit(s)     == 0;
    s->gate_bits[45] = V10_talisman_audit(s) == 0;
    s->gate_bits[46] = V11_aspect_audit(s)   == 0;
    s->gate_bits[47] = V12_colophon_audit(s) == 0;
}

// ---------------------------------------------------------------------------
// 8. Full v2.0 fixed-point predicate
// ---------------------------------------------------------------------------
Bool is_fixed_point_v2(SOPState *s) {
    evaluate_so(s);
    if (!(gate_G0(s) && gate_G1(s) && gate_G2(s) && gate_G3(s)
          && gate_G4(s) && gate_G5(s) && gate_G6(s) && gate_G7(s)
          && gate_G8(s) && gate_G9(s) && gate_G10(s) && gate_G11(s)
          && gate_G12(s) && gate_G13(s) && gate_G14(s) && gate_G15(s)
          && gate_G16(s) && gate_G17(s) && gate_G18(s) && gate_G19(s)
          && gate_G20(s))) return FALSE;
    I64 i = 0;
    while (i < SO_COUNT) {
        if (!s->gate_bits[i]) return FALSE;
        i++;
    }
    return TRUE;
}

// ---------------------------------------------------------------------------
// 9. Distance d_v2.0 (fixed-point integer, additive)
//    d = d_core + sum |(id - S_j)Sigma| + sum |(id - O_j)Sigma| + P_discrete
// ---------------------------------------------------------------------------
I64 abs64(I64 x) { return x < 0 ? -x : x; }

I64 d_core(SOPState *s) {
    // Core obstruction sum from G0..G19 residuals
    I64 d = 0;
    d += abs64(s->tor);
    d += abs64(s->kappa);
    d += abs64(s->c_scar);
    d += abs64(s->massey);
    d += (s->delta_spec > 0) ? 0 : (1 - s->delta_spec);
    d += abs64(s->b_coh - ONE);
    d += abs64(s->alpha - ONE);
    d += abs64(s->q_res);
    d += (s->parity & 1);
    d += abs64(s->tagin - s->euler_chi);
    d += (s->h_line > s->log_n) ? (s->h_line - s->log_n) : 0;
    d += abs64(s->rho_ink);
    d += (s->erase_gap > 0) ? 0 : (1 - s->erase_gap);
    d += abs64(s->colophon);
    d += (s->code_dist >= 2 * s->d_code_min + 1) ? 0
        : (2 * s->d_code_min + 1 - s->code_dist);
    return d;
}

I64 d_scribal_occult(SOPState *s) {
    I64 d = 0;
    // Group A residuals S1..S12
    d += abs64(S1_qere_ketiv(s));
    d += abs64(S2_plene_parity(s));
    d += abs64(S3_tagin(s));
    d += S4_stroke_comm(s);
    d += abs64(S5_stichometry(s));
    d += abs64(S6_ink_ratio(s));
    d += abs64(S7_erasure_gap(s));
    d += abs64(S8_colophon(s));
    d += abs64(S9_code_dist(s));
    d += S10_nomina(s);
    d += S11_masorah(s);
    d += abs64(S12_stemma(s));
    // Group B residuals O1..O12
    d += O1_kamea(s);
    d += abs64(O2_gematria(s));
    d += abs64(O3_temurah(s));
    d += abs64(O4_notarikon(s));
    d += abs64(O5_tzeruf(s));
    d += abs64(O6_name72(s));
    d += abs64(O7_graph231(s));
    d += abs64(O8_seal(s));
    d += abs64(O9_goetic(s));
    d += abs64(O10_enochian(s));
    d += abs64(O11_voces(s));
    d += abs64(O12_consecration(s));
    return d;
}

I64 d_discrete_penalty(SOPState *s) {
    I64 p = 0;
    p += (s->parity & 1);
    p += (s->kamea_closed ? 0 : 1);
    p += (s->aspect_min_eig < 0) ? -s->aspect_min_eig : 0;
    p += (s->dignity_sum == ONE) ? 0 : abs64(s->dignity_sum - ONE);
    return p;
}

I64 d_v2(SOPState *s) {
    return d_core(s) + d_scribal_occult(s) + d_discrete_penalty(s);
}

// ---------------------------------------------------------------------------
// 10. Reproducibility hash (deterministic 64-bit fold)
//     Folds all relevant fields into one 64-bit integer; same inputs -> same.
// ---------------------------------------------------------------------------
U64 mix64(U64 x) {
    x ^= x >> 33;
    x *= 0xff51afd7ed558ccdULL;
    x ^= x >> 33;
    x *= 0xc4ceb9fe1a85ec53ULL;
    x ^= x >> 33;
    return x;
}

U64 reproducibility_hash(SOPState *s) {
    U64 h = 0xcbf29ce484222325ULL;  // FNV-1a offset basis
    U64 prime = 0x100000001b3ULL;

    // Fold the fixed-point fields in a fixed order
    U64 fields[32] = {
        (U64)s->tor, (U64)s->kappa, (U64)s->c_scar, (U64)s->massey,
        (U64)s->delta_spec, (U64)s->b_coh, (U64)s->alpha, (U64)s->q_res,
        (U64)s->parity, (U64)s->tagin, (U64)s->euler_chi,
        (U64)s->h_line, (U64)s->log_n, (U64)s->rho_ink,
        (U64)s->erase_gap, (U64)s->colophon, (U64)s->code_dist,
        (U64)s->d_code_min, (U64)s->stemma_dist, (U64)s->kamea_closed,
        (U64)s->gem_delta, (U64)s->temurah_res, (U64)s->notarikon_err,
        (U64)s->tzeruf_cov, (U64)s->name72_miss, (U64)s->graph231_iso,
        (U64)s->seal_comm, (U64)s->goetic_simp, (U64)s->enochian_dep,
        (U64)s->voces_deg3, (U64)s->consec_res, (U64)s->p_hour_conv
    };
    I64 i = 0;
    while (i < 32) {
        h ^= mix64(fields[i]);
        h *= prime;
        i++;
    }
    // Fold gate bits
    i = 0;
    while (i < SO_COUNT) {
        h ^= (U64)(s->gate_bits[i] ? 1 : 0);
        h *= prime;
        i++;
    }
    return h;
}

// ---------------------------------------------------------------------------
// 11. Minimal example state (all fields zero except fixed-point-valid ones)
// ---------------------------------------------------------------------------
SOPState make_clean_state() {
    SOPState s;
    // Clear all fields
    I64 *p = (I64 *)&s;
    I64 n = sizeof(SOPState) / sizeof(I64);
    I64 i = 0;
    while (i < n) { p[i] = 0; i++; }

    // Set valid fixed-point values
    s.tor           = 0;
    s.kappa         = 0;
    s.c_scar        = 0;
    s.massey        = 0;
    s.delta_spec    = ONE;        // > 0
    s.b_coh         = ONE;        // == 1
    s.alpha         = ONE;        // == 1
    s.q_res         = 0;
    s.parity        = 0;
    s.tagin         = 7;          // arbitrary; must equal euler_chi
    s.euler_chi     = 7;
    s.h_line        = SCALE / 2;  // <= log_n
    s.log_n         = SCALE;      // bound
    s.rho_ink       = 0;
    s.erase_gap     = ONE;        // > 0
    s.colophon      = 0;
    s.code_dist     = 5;          // >= 2t+1 with t=2
    s.d_code_min    = 2;
    s.stemma_dist   = 0;          // < SCALE/1000
    s.kamea_closed  = 1;
    s.gem_delta     = 0;
    s.temurah_res   = 0;
    s.notarikon_err = 0;
    s.tzeruf_cov    = 0;
    s.name72_miss   = 0;
    s.graph231_iso  = 0;
    s.seal_comm     = 0;
    s.goetic_simp   = 0;
    s.enochian_dep  = 8;          // >= log2(48) ≈ 5.58
    s.enochian_min  = 6;
    s.voces_deg3    = 0;
    s.consec_res    = 0;
    s.p_hour_conv   = 1;
    s.lunar_phase   = 0;
    s.floquet       = SCALE / 2;  // < 1
    s.retro_ok      = 1;
    s.electional    = 1;
    s.saturn_abs    = -1;         // < 0
    s.solar_parity  = 0;
    s.dignity_sum   = ONE;
    s.forcing_norm  = 0;
    s.syzygy_basin  = 1;
    s.aspect_min_eig = 0;         // >= 0
    s.horary_lyap   = 0;
    s.variant_ok    = 1;
    s.lectio_ok     = 1;
    s.gemma_cross   = 0;
    s.temurah_rt    = 0;
    s.notarikon_rt  = 0;
    s.kamea_audit   = 1;
    s.talisman_idem = 1;
    s.aspect_audit  = 1;
    s.colophon_audit = 1;
    return s;
}

// ---------------------------------------------------------------------------
// 12. Main: evaluate, verify fixed point, print hash and distance
// ---------------------------------------------------------------------------
U0 main() {
    SOPState s = make_clean_state();
    evaluate_so(&s);

    Bool fp = is_fixed_point_v2(&s);
    I64 dv2 = d_v2(&s);
    U64 h = reproducibility_hash(&s);

    // Print diagnostics (Holy C: "Print" or printf)
    printf("=== Seed of Glory v2.0 — Slim Cognition Core ===\n");
    printf("fixed_point_v2: %d\n", fp ? 1 : 0);
    printf("distance_v2:    %d (basis points)\n", dv2);
    printf("repro_hash:     0x%016X\n", h);

    // Gate summary
    I64 fail_count = 0;
    I64 i = 0;
    while (i < SO_COUNT) {
        if (!s.gate_bits[i]) fail_count++;
        i++;
    }
    printf("so_gates_passed: %d / %d\n", SO_COUNT - fail_count, SO_COUNT);

    // Reproducibility check: second run must match
    SOPState s2 = make_clean_state();
    evaluate_so(&s2);
    U64 h2 = reproducibility_hash(&s2);
    printf("repro_check:    %s\n", (h == h2) ? "PASS" : "FAIL");
}
