/*
 * Copyright (c) 2026 David R. MacIver. All rights reserved.
 * Released under Apache 2.0 license as described in the file LICENSE.
 *
 * Fast bit-parallel operator-closure, minimal-unwitnessed-assignment (size <= 3),
 * and operator-equivalence graph engine for Topology by Example.
 *
 * Compiled on demand by tools/frontier_closure.py with -DN_PROPS=<count>
 * (and optional -DMAX_CLAUSE_WORDS=<count>).
 *
 * This file was written by Gemini (Google's AI model) working under the direction
 * of David R. MacIver, who reviews it and is responsible for it.
 */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <pthread.h>
#include <time.h>

#ifndef N_PROPS
#define N_PROPS 302
#endif
#define MAX_PROPS N_PROPS
#define W (2 * N_PROPS)
/* Number of 64-bit words holding the W literals, and total words in State
   (reserving bits 56..63 of w[NW - 1] for the 8-bit condition set index). */
#define CM_BITS 8
#define CM_SHIFT (64 - CM_BITS)
#define CM_MASK ((1ULL << CM_BITS) - 1ULL)
#define MAX_COND_MASKS (1U << CM_BITS)
#define NW_LITS ((W + 63) / 64)
#define NW ((W + CM_BITS + 63) / 64)
#define LIT_LAST_BITS (W - 64 * (NW_LITS - 1))
#define LIT_LAST_MASK ((LIT_LAST_BITS == 64) ? ~0ULL : ((1ULL << LIT_LAST_BITS) - 1ULL))
#define LAST_MASK ((NW > NW_LITS) ? 0ULL : LIT_LAST_MASK)
#ifndef MAX_LIT_WORDS
#define MAX_LIT_WORDS (((3 * W + 63) / 64) + 2)
#endif
#ifndef MAX_CLAUSE_WORDS
#define MAX_CLAUSE_WORDS 64
#endif

typedef struct { uint64_t w[NW]; } State;

/* A state and the dispatch table use indices. Dominance and population
   counts must use the underlying sets, even for nonconsecutive masks. */
static uint64_t condition_sets[MAX_COND_MASKS];

static inline uint32_t state_cm(const State *s) { return (uint32_t)((s->w[NW - 1] >> CM_SHIFT) & CM_MASK); }
static inline void state_set_cm(State *s, uint32_t cm) {
    s->w[NW - 1] = (s->w[NW - 1] & LAST_MASK) | (((uint64_t)cm & CM_MASK) << CM_SHIFT);
}
static inline int state_has_lit(const State *s, uint16_t lit) {
    return (int)((s->w[lit >> 6] >> (lit & 63)) & 1ULL);
}
static inline int state_eq_full(const State *a, const State *b) {
    for (int k = 0; k < NW; k++) if (a->w[k] != b->w[k]) return 0;
    return 1;
}
static inline int state_eq_lits(const State *a, const State *b) {
    for (int k = 0; k < NW - 1; k++) if (a->w[k] != b->w[k]) return 0;
    return ((a->w[NW - 1] ^ b->w[NW - 1]) & LAST_MASK) == 0;
}
static inline int state_dominates_full(const State *a, const State *b) {
    for (int k = 0; k < NW - 1; k++) if ((a->w[k] & b->w[k]) != b->w[k]) return 0;
    if (((a->w[NW - 1] & b->w[NW - 1]) & LAST_MASK) != (b->w[NW - 1] & LAST_MASK)) return 0;
    uint64_t ca = condition_sets[state_cm(a)], cb = condition_sets[state_cm(b)];
    return (ca & cb) == cb;
}
static inline int state_dominates_fast(const State *a, const State *b) {
#if NW >= 2
    if ((a->w[0] & b->w[0]) != b->w[0]) return 0;
    if (NW > 2 && (a->w[1] & b->w[1]) != b->w[1]) return 0;
#endif
    return state_dominates_full(a, b);
}
static inline uint64_t state_hash_full(const State *s) {
    uint64_t h = 0x517cc1b727220a95ULL;
    for (int k = 0; k < NW; k++) {
        h ^= s->w[k] + 0x9e3779b97f4a7c15ULL + (h << 6) + (h >> 2);
    }
    return h ^ (h >> 30);
}
static inline uint64_t state_hash_lits(const State *s) {
    uint64_t h = 0x517cc1b727220a95ULL;
    for (int k = 0; k < NW - 1; k++) {
        h ^= s->w[k] + 0x9e3779b97f4a7c15ULL + (h << 6) + (h >> 2);
    }
    h ^= (s->w[NW - 1] & LAST_MASK) + 0x9e3779b97f4a7c15ULL + (h << 6) + (h >> 2);
    return h ^ (h >> 30);
}
static inline int state_popcnt(const State *s) {
    int c = 0;
    for (int k = 0; k < NW - 1; k++) c += __builtin_popcountll(s->w[k]);
    c += __builtin_popcountll(s->w[NW - 1] & LAST_MASK);
    c += __builtin_popcountll(condition_sets[state_cm(s)]);
    return c;
}

static double now_sec(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return ts.tv_sec + 1e-9 * ts.tv_nsec;
}

#define COMPACT_PROG_FLAG 0x80000000U
#define DELTA_PROG_FLAG   0x40000000U

typedef struct Program Program;
struct Program {
    uint32_t arity, res_cm, n_lits, n_long, n_lit_words, n_clause_words;
    uint8_t compiled;
    int32_t prefix_pid;
    const Program *pref_prog;
    uint32_t n_unit, n_bin_edges, n_long_lits;
    uint16_t *raw_unit, *raw_bin_edges, *raw_long_lits;
    uint32_t *raw_long_starts;
    uint32_t *sc_min, *sc_max, *wc_min, *wc_max;
    uint64_t unit_closed[MAX_LIT_WORDS];
    uint64_t unit_sat[MAX_CLAUSE_WORDS];
    uint64_t unit_wake[MAX_CLAUSE_WORDS];
    uint64_t *bin_closure, *sat_closure, *wake_closure, *long_clauses;
    const uint64_t **sat_row, **wake_row;
    uint32_t *sat_len, *wake_len;
};

static Program *progs;

static void init_dense_rows(Program *p) {
    uint32_t n_lits = p->n_lits, nc = p->n_clause_words;
    p->sat_row = malloc((size_t)(n_lits ? n_lits : 1) * sizeof(const uint64_t *));
    p->wake_row = malloc((size_t)(n_lits ? n_lits : 1) * sizeof(const uint64_t *));
    p->sat_len = malloc((size_t)(n_lits ? n_lits : 1) * sizeof(uint32_t));
    p->wake_len = malloc((size_t)(n_lits ? n_lits : 1) * sizeof(uint32_t));
    for (uint32_t lit = 0; lit < n_lits; lit++) {
        p->sat_row[lit] = p->sat_closure + (size_t)lit * nc;
        p->wake_row[lit] = p->wake_closure + (size_t)lit * nc;
        p->sat_len[lit] = nc;
        p->wake_len[lit] = nc;
    }
}

static void compile_delta_program(Program *p, const Program *pref) {
    uint32_t n_lits = p->n_lits, n_long = p->n_long;
    uint32_t lw = p->n_lit_words, nc = p->n_clause_words;
    uint32_t cw = n_long ? ((n_long + 63U) / 64U) : 0U;
    uint32_t pref_lits = pref->n_lits, pref_long = pref->n_long;
    uint32_t lw_p = pref->n_lit_words, nc_p = pref->n_clause_words;
    uint32_t cw_p = pref_long ? ((pref_long + 63U) / 64U) : 0U;
    uint32_t d_long = n_long - pref_long;
    uint32_t base_w = pref_long >> 6;
    uint32_t dcw = (d_long && cw > base_w) ? (cw - base_w) : 0U;

    p->pref_prog = pref;
    p->bin_closure = calloc((size_t)n_lits * lw, sizeof(uint64_t));
    /* Only store delta long clauses; eval_prog reads prefix clauses straight from pref->long_clauses! */
    p->long_clauses = calloc((size_t)(d_long ? d_long : 1) * lw, sizeof(uint64_t));
    p->sat_row = calloc(n_lits ? n_lits : 1, sizeof(const uint64_t *));
    p->wake_row = calloc(n_lits ? n_lits : 1, sizeof(const uint64_t *));
    p->sat_len = calloc(n_lits ? n_lits : 1, sizeof(uint32_t));
    p->wake_len = calloc(n_lits ? n_lits : 1, sizeof(uint32_t));

    /* Populate delta long clauses and their compact lit->clause masks (only dcw words wide). */
    uint64_t *d_lc = dcw ? calloc((size_t)n_lits * dcw, sizeof(uint64_t)) : NULL;
    uint8_t *has_dcl = dcw ? calloc(n_lits, sizeof(uint8_t)) : NULL;
    uint64_t has_dcl_mask[MAX_LIT_WORDS], has_dcl_opp_mask[MAX_LIT_WORDS];
    memset(has_dcl_mask, 0, sizeof(has_dcl_mask));
    memset(has_dcl_opp_mask, 0, sizeof(has_dcl_opp_mask));
    for (uint32_t dj = 0; dj < d_long; dj++) {
        uint32_t j = pref_long + dj;
        uint32_t s = p->raw_long_starts[dj];
        uint32_t e = p->raw_long_starts[dj + 1];
        uint32_t dw_idx = (j >> 6) - base_w;
        uint64_t bit = 1ULL << (j & 63);
        uint64_t *lc_row = p->long_clauses + (size_t)dj * lw;
        for (uint32_t q = s; q < e; q++) {
            uint32_t l = p->raw_long_lits[q];
            if (l < n_lits) {
                if (dcw) {
                    d_lc[(size_t)l * dcw + dw_idx] |= bit;
                    has_dcl[l] = 1;
                    has_dcl_mask[l >> 6] |= 1ULL << (l & 63);
                    uint32_t lo = l ^ 1U;
                    if (lo < n_lits) has_dcl_opp_mask[lo >> 6] |= 1ULL << (lo & 63);
                }
                if (lw) lc_row[l >> 6] |= 1ULL << (l & 63);
            }
        }
    }

    /* Build CSR adjacency for delta binary edges (~100-800 edges). */
    uint32_t *deg = calloc(n_lits + 1, sizeof(uint32_t));
    uint64_t delta_src_mask[MAX_LIT_WORDS];
    memset(delta_src_mask, 0, sizeof(delta_src_mask));
    for (uint32_t i = 0; i < p->n_bin_edges; i++) {
        uint32_t u = p->raw_bin_edges[2 * i];
        uint32_t v = p->raw_bin_edges[2 * i + 1];
        if (u < n_lits && v < n_lits) {
            deg[u + 1]++;
            delta_src_mask[u >> 6] |= 1ULL << (u & 63);
        }
    }
    for (uint32_t i = 0; i < n_lits; i++) deg[i + 1] += deg[i];
    uint32_t total_de = deg[n_lits];
    uint16_t *de_dst = total_de ? malloc((size_t)total_de * sizeof(uint16_t)) : NULL;
    uint32_t *cur = malloc((size_t)n_lits * sizeof(uint32_t));
    memcpy(cur, deg, (size_t)n_lits * sizeof(uint32_t));
    for (uint32_t i = 0; i < p->n_bin_edges; i++) {
        uint32_t u = p->raw_bin_edges[2 * i];
        uint32_t v = p->raw_bin_edges[2 * i + 1];
        if (u < n_lits && v < n_lits) de_dst[cur[u]++] = (uint16_t)v;
    }
    free(cur);

    /* Dynamically allocate sat/wake rows ONLY for literals that differ from prefix/zero! */
    uint32_t sat_cap = 256, wake_cap = 256, sat_used = 0, wake_used = 0;
    uint32_t *sat_off = malloc((size_t)n_lits * sizeof(uint32_t));
    uint32_t *wake_off = malloc((size_t)n_lits * sizeof(uint32_t));
    for (uint32_t i = 0; i < n_lits; i++) { sat_off[i] = UINT32_MAX; wake_off[i] = UINT32_MAX; }
    uint64_t *sat_pool = cw ? calloc((size_t)sat_cap * nc, sizeof(uint64_t)) : NULL;
    uint64_t *wake_pool = cw ? calloc((size_t)wake_cap * nc, sizeof(uint64_t)) : NULL;

    uint64_t closed[MAX_LIT_WORDS], pending[MAX_LIT_WORDS], entered[MAX_LIT_WORDS];
    for (uint32_t lit = 0; lit < n_lits; lit++) {
        if (lit < pref_lits) {
            memcpy(closed, pref->bin_closure + (size_t)lit * lw_p, (size_t)lw_p * sizeof(uint64_t));
            for (uint32_t k = lw_p; k < lw; k++) closed[k] = 0;
        } else {
            for (uint32_t k = 0; k < lw; k++) closed[k] = 0;
            closed[lit >> 6] = 1ULL << (lit & 63);
        }
        uint8_t has_pending = 0;
        for (uint32_t k = 0; k < lw; k++) {
            uint64_t m = closed[k] & delta_src_mask[k];
            pending[k] = m;
            if (m) has_pending = 1;
        }
        uint8_t has_entered = 0;
        if (has_pending) {
            for (uint32_t k = 0; k < lw_p; k++) entered[k] = 0;
            uint32_t cursor = 0;
            while (cursor < lw) {
                uint64_t wval = pending[cursor];
                if (!wval) { cursor++; continue; }
                uint32_t tz = (uint32_t)__builtin_ctzll(wval);
                pending[cursor] = wval ^ (1ULL << tz);
                uint32_t u = (cursor << 6) + tz;
                for (uint32_t ei = deg[u]; ei < deg[u + 1]; ei++) {
                    uint32_t v = de_dst[ei];
                    uint32_t vw = v >> 6;
                    uint64_t vb = 1ULL << (v & 63);
                    if (closed[vw] & vb) continue;
                    if (v < pref_lits) {
                        entered[vw] |= vb;
                        has_entered = 1;
                        const uint64_t *pbc = pref->bin_closure + (size_t)v * lw_p;
                        for (uint32_t k = 0; k < lw_p; k++) {
                            uint64_t nb = pbc[k] & ~closed[k];
                            if (nb) {
                                closed[k] |= nb;
                                uint64_t pm = nb & delta_src_mask[k];
                                if (pm) {
                                    pending[k] |= pm;
                                    if (k < cursor) cursor = k;
                                }
                            }
                        }
                    } else {
                        closed[vw] |= vb;
                        if (delta_src_mask[vw] & vb) {
                            pending[vw] |= vb;
                            if (vw < cursor) cursor = vw;
                        }
                    }
                }
            }
        }
        memcpy(p->bin_closure + (size_t)lit * lw, closed, (size_t)lw * sizeof(uint64_t));

        if (!cw) continue;
        uint8_t hits_ds = 0, hits_dw = 0;
        if (dcw) {
            for (uint32_t k = 0; k < lw; k++) {
                if (closed[k] & has_dcl_mask[k]) hits_ds = 1;
                if (closed[k] & has_dcl_opp_mask[k]) hits_dw = 1;
            }
        }
        /* Fast zero-copy path for sat_row */
        if (!has_entered && !hits_ds) {
            if (lit < pref_lits && cw_p && pref->sc_min[lit] < pref->sc_max[lit]) {
                p->sat_row[lit] = pref->sat_closure + (size_t)lit * nc_p;
                p->sat_len[lit] = pref->sc_max[lit];
            }
        } else {
            if (sat_used == sat_cap) {
                uint32_t old = sat_cap;
                sat_cap *= 2;
                sat_pool = realloc(sat_pool, (size_t)sat_cap * nc * sizeof(uint64_t));
                memset(sat_pool + (size_t)old * nc, 0, (size_t)(sat_cap - old) * nc * sizeof(uint64_t));
            }
            uint32_t slot = sat_used++;
            sat_off[lit] = slot;
            uint64_t *s_mask = sat_pool + (size_t)slot * nc;
            uint32_t smax = 0;
            if (lit < pref_lits && cw_p) {
                uint32_t sa = pref->sc_min[lit], sb = pref->sc_max[lit];
                if (sa < sb) {
                    memcpy(s_mask + sa, pref->sat_closure + (size_t)lit * nc_p + sa, (size_t)(sb - sa) * sizeof(uint64_t));
                    smax = sb;
                }
            }
            if (has_entered && cw_p) {
                for (uint32_t k = 0; k < lw_p; k++) {
                    uint64_t eb = entered[k];
                    while (eb) {
                        uint32_t tz = (uint32_t)__builtin_ctzll(eb);
                        eb &= eb - 1;
                        uint32_t v = (k << 6) + tz;
                        uint32_t sa = pref->sc_min[v], sb = pref->sc_max[v];
                        if (sa < sb) {
                            const uint64_t *src = pref->sat_closure + (size_t)v * nc_p;
                            for (uint32_t i = sa; i < sb; i++) s_mask[i] |= src[i];
                            if (sb > smax) smax = sb;
                        }
                    }
                }
            }
            if (hits_ds) {
                for (uint32_t k = 0; k < lw; k++) {
                    uint64_t cb = closed[k] & has_dcl_mask[k];
                    while (cb) {
                        uint32_t tz = (uint32_t)__builtin_ctzll(cb);
                        cb &= cb - 1;
                        uint32_t z = (k << 6) + tz;
                        const uint64_t *dlc = d_lc + (size_t)z * dcw;
                        for (uint32_t d = 0; d < dcw; d++) s_mask[base_w + d] |= dlc[d];
                    }
                }
                if (base_w + dcw > smax) smax = base_w + dcw;
            }
            p->sat_len[lit] = smax;
        }
        /* Fast zero-copy path for wake_row */
        if (!has_entered && !hits_dw) {
            if (lit < pref_lits && cw_p && pref->wc_min[lit] < pref->wc_max[lit]) {
                p->wake_row[lit] = pref->wake_closure + (size_t)lit * nc_p;
                p->wake_len[lit] = pref->wc_max[lit];
            }
        } else {
            if (wake_used == wake_cap) {
                uint32_t old = wake_cap;
                wake_cap *= 2;
                wake_pool = realloc(wake_pool, (size_t)wake_cap * nc * sizeof(uint64_t));
                memset(wake_pool + (size_t)old * nc, 0, (size_t)(wake_cap - old) * nc * sizeof(uint64_t));
            }
            uint32_t slot = wake_used++;
            wake_off[lit] = slot;
            uint64_t *w_mask = wake_pool + (size_t)slot * nc;
            uint32_t wmax = 0;
            if (lit < pref_lits && cw_p) {
                uint32_t wa = pref->wc_min[lit], wb = pref->wc_max[lit];
                if (wa < wb) {
                    memcpy(w_mask + wa, pref->wake_closure + (size_t)lit * nc_p + wa, (size_t)(wb - wa) * sizeof(uint64_t));
                    wmax = wb;
                }
            }
            if (has_entered && cw_p) {
                for (uint32_t k = 0; k < lw_p; k++) {
                    uint64_t eb = entered[k];
                    while (eb) {
                        uint32_t tz = (uint32_t)__builtin_ctzll(eb);
                        eb &= eb - 1;
                        uint32_t v = (k << 6) + tz;
                        uint32_t wa = pref->wc_min[v], wb = pref->wc_max[v];
                        if (wa < wb) {
                            const uint64_t *src = pref->wake_closure + (size_t)v * nc_p;
                            for (uint32_t i = wa; i < wb; i++) w_mask[i] |= src[i];
                            if (wb > wmax) wmax = wb;
                        }
                    }
                }
            }
            if (hits_dw) {
                for (uint32_t k = 0; k < lw; k++) {
                    uint64_t cb = closed[k] & has_dcl_opp_mask[k];
                    while (cb) {
                        uint32_t tz = (uint32_t)__builtin_ctzll(cb);
                        cb &= cb - 1;
                        uint32_t z_opp = ((k << 6) + tz) ^ 1U;
                        const uint64_t *dlc = d_lc + (size_t)z_opp * dcw;
                        for (uint32_t d = 0; d < dcw; d++) w_mask[base_w + d] |= dlc[d];
                    }
                }
                if (base_w + dcw > wmax) wmax = base_w + dcw;
            }
            p->wake_len[lit] = wmax;
        }
    }
    p->sat_closure = sat_pool;
    p->wake_closure = wake_pool;
    for (uint32_t lit = 0; lit < n_lits; lit++) {
        if (sat_off[lit] != UINT32_MAX) p->sat_row[lit] = sat_pool + (size_t)sat_off[lit] * nc;
        if (wake_off[lit] != UINT32_MAX) p->wake_row[lit] = wake_pool + (size_t)wake_off[lit] * nc;
    }

    memset(p->unit_closed, 0, sizeof(p->unit_closed));
    memset(p->unit_sat, 0, sizeof(p->unit_sat));
    memset(p->unit_wake, 0, sizeof(p->unit_wake));
    for (uint32_t i = 0; i < p->n_unit; i++) {
        uint32_t idx = p->raw_unit[i];
        if (idx < n_lits) {
            const uint64_t *bc = p->bin_closure + (size_t)idx * lw;
            for (uint32_t k = 0; k < lw; k++) p->unit_closed[k] |= bc[k];
            uint32_t sl = p->sat_len[idx];
            if (sl) {
                const uint64_t *sc = p->sat_row[idx];
                for (uint32_t k = 0; k < sl; k++) p->unit_sat[k] |= sc[k];
            }
            uint32_t wl = p->wake_len[idx];
            if (wl) {
                const uint64_t *wc = p->wake_row[idx];
                for (uint32_t k = 0; k < wl; k++) p->unit_wake[k] |= wc[k];
            }
        }
    }

    free(d_lc); free(has_dcl); free(deg); free(de_dst); free(sat_off); free(wake_off);
    free(p->raw_unit); free(p->raw_bin_edges); free(p->raw_long_starts); free(p->raw_long_lits);
    p->raw_unit = NULL; p->raw_bin_edges = NULL; p->raw_long_starts = NULL; p->raw_long_lits = NULL;
    p->compiled = 1;
}

static void compile_program(Program *p) {
    if (p->compiled) return;
    if (p->prefix_pid >= 0) {
        compile_program(&progs[p->prefix_pid]);
        compile_delta_program(p, &progs[p->prefix_pid]);
        return;
    }
    uint32_t n_lits = p->n_lits, n_long = p->n_long;
    uint32_t lw = p->n_lit_words, nc = p->n_clause_words;
    uint32_t cw = n_long ? ((n_long + 63U) / 64U) : 0U;

    uint64_t *bin_adj = calloc((size_t)n_lits * lw, sizeof(uint64_t));
    uint8_t *has_adj = calloc(n_lits, sizeof(uint8_t));
    for (uint32_t i = 0; i < p->n_bin_edges; i++) {
        uint32_t u = p->raw_bin_edges[2 * i];
        uint32_t v = p->raw_bin_edges[2 * i + 1];
        if (u < n_lits && v < n_lits) {
            bin_adj[(size_t)u * lw + (v >> 6)] |= 1ULL << (v & 63);
            has_adj[u] = 1;
        }
    }

    p->bin_closure = calloc((size_t)n_lits * lw, sizeof(uint64_t));
    p->sat_closure = calloc((size_t)n_lits * nc, sizeof(uint64_t));
    p->wake_closure = calloc((size_t)n_lits * nc, sizeof(uint64_t));
    p->long_clauses = calloc((size_t)(n_long ? n_long : 1) * lw, sizeof(uint64_t));

    uint64_t *lit_clauses = cw ? calloc((size_t)n_lits * cw, sizeof(uint64_t)) : NULL;
    uint32_t *lc_min = cw ? malloc(n_lits * sizeof(uint32_t)) : NULL;
    uint32_t *lc_max = cw ? calloc(n_lits, sizeof(uint32_t)) : NULL;
    if (cw) {
        for (uint32_t i = 0; i < n_lits; i++) lc_min[i] = cw;
    }
    for (uint32_t j = 0; j < n_long; j++) {
        uint32_t s = p->raw_long_starts[j];
        uint32_t e = p->raw_long_starts[j + 1];
        uint32_t w_idx = j >> 6;
        uint64_t bit = 1ULL << (j & 63);
        uint64_t *lc_row = p->long_clauses + (size_t)j * lw;
        for (uint32_t q = s; q < e; q++) {
            uint32_t l = p->raw_long_lits[q];
            if (l < n_lits) {
                if (cw) {
                    lit_clauses[(size_t)l * cw + w_idx] |= bit;
                    if (w_idx < lc_min[l]) lc_min[l] = w_idx;
                    if (w_idx + 1 > lc_max[l]) lc_max[l] = w_idx + 1;
                }
                if (lw) lc_row[l >> 6] |= 1ULL << (l & 63);
            }
        }
    }

    uint32_t *sc_min = cw ? malloc(n_lits * sizeof(uint32_t)) : NULL;
    uint32_t *sc_max = cw ? calloc(n_lits, sizeof(uint32_t)) : NULL;
    uint32_t *wc_min = cw ? malloc(n_lits * sizeof(uint32_t)) : NULL;
    uint32_t *wc_max = cw ? calloc(n_lits, sizeof(uint32_t)) : NULL;
    if (cw) {
        for (uint32_t i = 0; i < n_lits; i++) { sc_min[i] = cw; wc_min[i] = cw; }
    }

    uint64_t todo[MAX_LIT_WORDS], closed[MAX_LIT_WORDS];
    for (uint32_t lit = 0; lit < n_lits; lit++) {
        uint64_t *s_mask = p->sat_closure + (size_t)lit * nc;
        uint64_t *w_mask = p->wake_closure + (size_t)lit * nc;
        uint32_t smin = cw, smax = 0, wmin = cw, wmax = 0;
        if (cw) {
            if (lc_min[lit] < lc_max[lit]) {
                smin = lc_min[lit]; smax = lc_max[lit];
                memcpy(s_mask + smin, lit_clauses + (size_t)lit * cw + smin, (size_t)(smax - smin) * sizeof(uint64_t));
            }
            uint32_t opp = lit ^ 1U;
            if (opp < n_lits && lc_min[opp] < lc_max[opp]) {
                wmin = lc_min[opp]; wmax = lc_max[opp];
                memcpy(w_mask + wmin, lit_clauses + (size_t)opp * cw + wmin, (size_t)(wmax - wmin) * sizeof(uint64_t));
            }
        }
        if (has_adj[lit]) {
            const uint64_t *adj = bin_adj + (size_t)lit * lw;
            memcpy(closed, adj, (size_t)lw * sizeof(uint64_t));
            closed[lit >> 6] |= 1ULL << (lit & 63);
            memcpy(todo, adj, (size_t)lw * sizeof(uint64_t));
            uint32_t cursor = 0;
            while (cursor < lw) {
                uint64_t wval = todo[cursor];
                if (!wval) { cursor++; continue; }
                uint32_t tz = (uint32_t)__builtin_ctzll(wval);
                uint32_t idx = (cursor << 6) + tz;
                if (idx < lit) {
                    const uint64_t *done = p->bin_closure + (size_t)idx * lw;
                    for (uint32_t k = 0; k < lw; k++) {
                        uint64_t d = done[k];
                        closed[k] |= d;
                        todo[k] &= ~d;
                    }
                    if (cw) {
                        if (sc_min[idx] < sc_max[idx]) {
                            uint32_t a = sc_min[idx], b = sc_max[idx];
                            const uint64_t *src = p->sat_closure + (size_t)idx * nc;
                            for (uint32_t k = a; k < b; k++) s_mask[k] |= src[k];
                            if (a < smin) smin = a;
                            if (b > smax) smax = b;
                        }
                        if (wc_min[idx] < wc_max[idx]) {
                            uint32_t a = wc_min[idx], b = wc_max[idx];
                            const uint64_t *src = p->wake_closure + (size_t)idx * nc;
                            for (uint32_t k = a; k < b; k++) w_mask[k] |= src[k];
                            if (a < wmin) wmin = a;
                            if (b > wmax) wmax = b;
                        }
                    }
                    continue;
                }
                todo[cursor] ^= 1ULL << tz;
                if (cw) {
                    if (lc_min[idx] < lc_max[idx]) {
                        uint32_t a = lc_min[idx], b = lc_max[idx];
                        const uint64_t *lc = lit_clauses + (size_t)idx * cw;
                        for (uint32_t k = a; k < b; k++) s_mask[k] |= lc[k];
                        if (a < smin) smin = a;
                        if (b > smax) smax = b;
                    }
                    uint32_t idx_opp = idx ^ 1U;
                    if (idx_opp < n_lits && lc_min[idx_opp] < lc_max[idx_opp]) {
                        uint32_t a = lc_min[idx_opp], b = lc_max[idx_opp];
                        const uint64_t *lco = lit_clauses + (size_t)idx_opp * cw;
                        for (uint32_t k = a; k < b; k++) w_mask[k] |= lco[k];
                        if (a < wmin) wmin = a;
                        if (b > wmax) wmax = b;
                    }
                }
                if (has_adj[idx]) {
                    const uint64_t *nxt_adj = bin_adj + (size_t)idx * lw;
                    for (uint32_t k = 0; k < lw; k++) {
                        uint64_t nxt = nxt_adj[k] & ~closed[k];
                        if (nxt) {
                            closed[k] |= nxt;
                            todo[k] |= nxt;
                            if (k < cursor) cursor = k;
                        }
                    }
                }
            }
            memcpy(p->bin_closure + (size_t)lit * lw, closed, (size_t)lw * sizeof(uint64_t));
        } else if (lw) {
            p->bin_closure[(size_t)lit * lw + (lit >> 6)] = 1ULL << (lit & 63);
        }
        if (cw) {
            sc_min[lit] = smin; sc_max[lit] = smax;
            wc_min[lit] = wmin; wc_max[lit] = wmax;
        }
    }

    memset(p->unit_closed, 0, sizeof(p->unit_closed));
    memset(p->unit_sat, 0, sizeof(p->unit_sat));
    memset(p->unit_wake, 0, sizeof(p->unit_wake));
    for (uint32_t i = 0; i < p->n_unit; i++) {
        uint32_t idx = p->raw_unit[i];
        if (idx < n_lits) {
            const uint64_t *bc = p->bin_closure + (size_t)idx * lw;
            for (uint32_t k = 0; k < lw; k++) p->unit_closed[k] |= bc[k];
            if (cw) {
                const uint64_t *sc = p->sat_closure + (size_t)idx * nc;
                const uint64_t *wc = p->wake_closure + (size_t)idx * nc;
                for (uint32_t k = sc_min[idx]; k < sc_max[idx]; k++) p->unit_sat[k] |= sc[k];
                for (uint32_t k = wc_min[idx]; k < wc_max[idx]; k++) p->unit_wake[k] |= wc[k];
            }
        }
    }

    free(bin_adj); free(has_adj); free(lit_clauses);
    free(lc_min); free(lc_max);
    if (p->arity == 0) {
        p->sc_min = sc_min; p->sc_max = sc_max;
        p->wc_min = wc_min; p->wc_max = wc_max;
    } else {
        free(sc_min); free(sc_max); free(wc_min); free(wc_max);
    }
    free(p->raw_unit); free(p->raw_bin_edges); free(p->raw_long_starts); free(p->raw_long_lits);
    p->raw_unit = NULL; p->raw_bin_edges = NULL; p->raw_long_starts = NULL; p->raw_long_lits = NULL;
    init_dense_rows(p);
    p->compiled = 1;
}

typedef struct { uint32_t arity; uint32_t *prog_ids; } Op;

static uint32_t n_props, n_conds, n_base, n_ops, n_progs, nw_file;
/* Archives with zero to two conditions also contain four mask slots. */
static uint32_t n_masks;
static State *base_states;
static Op *ops;

static void load_data(const char *path) {
    FILE *f = fopen(path, "rb");
    if (!f) { perror("fopen data"); exit(1); }
    setvbuf(f, NULL, _IOFBF, 1 << 20);
    uint32_t hdr[6];
    if (fread(hdr, sizeof(uint32_t), 6, f) != 6) exit(1);
    n_props = hdr[0]; n_conds = hdr[1]; n_base = hdr[2]; n_ops = hdr[3]; n_progs = hdr[4]; nw_file = hdr[5];
    if (n_props != MAX_PROPS || nw_file != NW) {
        fprintf(stderr, "Mismatch: n_props=%u (expected %d), NW=%u (expected %d)\n", n_props, MAX_PROPS, nw_file, NW);
        exit(1);
    }
    base_states = calloc(n_base, sizeof(State));
    for (uint32_t i = 0; i < n_base; i++) {
        uint64_t w[NW]; uint32_t cm;
        if (fread(w, sizeof(uint64_t), NW, f) != NW) exit(1);
        if (fread(&cm, sizeof(uint32_t), 1, f) != 1) exit(1);
        if (cm >= MAX_COND_MASKS) exit(1);
        memcpy(base_states[i].w, w, sizeof(w));
        state_set_cm(&base_states[i], cm);
    }
    if (n_conds <= 4) {
        n_masks = 1U << (n_conds < 2 ? 2 : n_conds);
        for (uint32_t i = 0; i < n_masks; i++) condition_sets[i] = i;
    } else {
        if (n_conds > 64 || fread(&n_masks, sizeof(uint32_t), 1, f) != 1 ||
            n_masks == 0 || n_masks > MAX_COND_MASKS ||
            fread(condition_sets, sizeof(uint64_t), n_masks, f) != n_masks) exit(1);
    }
    for (uint32_t i = 0; i < n_base; i++) if (state_cm(&base_states[i]) >= n_masks) exit(1);
    ops = calloc(n_ops, sizeof(Op));
    for (uint32_t i = 0; i < n_ops; i++) {
        if (fread(&ops[i].arity, sizeof(uint32_t), 1, f) != 1) exit(1);
        size_t n_pids = (size_t)n_masks * n_masks;
        ops[i].prog_ids = malloc(n_pids * sizeof(uint32_t));
        if (!ops[i].prog_ids) exit(1);
        if (fread(ops[i].prog_ids, sizeof(uint32_t), n_pids, f) != n_pids) exit(1);
    }
    progs = calloc(n_progs, sizeof(Program));
    for (uint32_t i = 0; i < n_progs; i++) {
        Program *p = &progs[i];
        uint32_t ph[6];
        if (fread(ph, sizeof(uint32_t), 6, f) != 6) exit(1);
        int is_compact = (ph[0] & COMPACT_PROG_FLAG) != 0;
        int is_delta = (ph[0] & DELTA_PROG_FLAG) != 0;
        p->arity = ph[0] & ~(COMPACT_PROG_FLAG | DELTA_PROG_FLAG);
        p->prefix_pid = -1;
        p->res_cm = ph[1]; p->n_lits = ph[2]; p->n_long = ph[3];
        if (p->res_cm >= n_masks) exit(1);
        p->n_lit_words = ph[4]; p->n_clause_words = ph[5];
        if (p->n_lit_words > MAX_LIT_WORDS || p->n_clause_words > MAX_CLAUSE_WORDS) {
            fprintf(stderr, "Overflow: lw=%u cw=%u\n", p->n_lit_words, p->n_clause_words);
            exit(1);
        }
        if (is_compact && is_delta) {
            uint32_t dh[4];
            if (fread(dh, sizeof(uint32_t), 4, f) != 4) exit(1);
            uint32_t ppid = dh[0];
            if (ppid >= i || p->n_long < progs[ppid].n_long || p->n_lits < progs[ppid].n_lits) exit(1);
            p->prefix_pid = (int32_t)ppid;
            p->n_unit = dh[1]; p->n_bin_edges = dh[2]; p->n_long_lits = dh[3];
            uint32_t d_long = p->n_long - progs[ppid].n_long;
            p->raw_unit = p->n_unit ? malloc((size_t)p->n_unit * sizeof(uint16_t)) : NULL;
            p->raw_bin_edges = p->n_bin_edges ? malloc((size_t)p->n_bin_edges * 2 * sizeof(uint16_t)) : NULL;
            p->raw_long_starts = malloc((size_t)(d_long + 1) * sizeof(uint32_t));
            p->raw_long_lits = p->n_long_lits ? malloc((size_t)p->n_long_lits * sizeof(uint16_t)) : NULL;
            if (p->n_unit && fread(p->raw_unit, sizeof(uint16_t), p->n_unit, f) != p->n_unit) exit(1);
            if (p->n_bin_edges && fread(p->raw_bin_edges, sizeof(uint16_t), (size_t)p->n_bin_edges * 2, f) != (size_t)p->n_bin_edges * 2) exit(1);
            if (fread(p->raw_long_starts, sizeof(uint32_t), (size_t)d_long + 1, f) != (size_t)d_long + 1) exit(1);
            if (p->n_long_lits && fread(p->raw_long_lits, sizeof(uint16_t), p->n_long_lits, f) != p->n_long_lits) exit(1);
            p->compiled = 0;
        } else if (is_compact) {
            uint32_t ch[3];
            if (fread(ch, sizeof(uint32_t), 3, f) != 3) exit(1);
            p->n_unit = ch[0]; p->n_bin_edges = ch[1]; p->n_long_lits = ch[2];
            p->raw_unit = p->n_unit ? malloc((size_t)p->n_unit * sizeof(uint16_t)) : NULL;
            p->raw_bin_edges = p->n_bin_edges ? malloc((size_t)p->n_bin_edges * 2 * sizeof(uint16_t)) : NULL;
            p->raw_long_starts = malloc((size_t)(p->n_long + 1) * sizeof(uint32_t));
            p->raw_long_lits = p->n_long_lits ? malloc((size_t)p->n_long_lits * sizeof(uint16_t)) : NULL;
            if (p->n_unit && fread(p->raw_unit, sizeof(uint16_t), p->n_unit, f) != p->n_unit) exit(1);
            if (p->n_bin_edges && fread(p->raw_bin_edges, sizeof(uint16_t), (size_t)p->n_bin_edges * 2, f) != (size_t)p->n_bin_edges * 2) exit(1);
            if (fread(p->raw_long_starts, sizeof(uint32_t), (size_t)p->n_long + 1, f) != (size_t)p->n_long + 1) exit(1);
            if (p->n_long_lits && fread(p->raw_long_lits, sizeof(uint16_t), p->n_long_lits, f) != p->n_long_lits) exit(1);
            p->compiled = 0;
        } else {
            if (fread(p->unit_closed, sizeof(uint64_t), p->n_lit_words, f) != p->n_lit_words) exit(1);
            if (fread(p->unit_sat, sizeof(uint64_t), p->n_clause_words, f) != p->n_clause_words) exit(1);
            if (fread(p->unit_wake, sizeof(uint64_t), p->n_clause_words, f) != p->n_clause_words) exit(1);
            p->bin_closure = malloc((size_t)p->n_lits * p->n_lit_words * sizeof(uint64_t));
            p->sat_closure = malloc((size_t)p->n_lits * p->n_clause_words * sizeof(uint64_t));
            p->wake_closure = malloc((size_t)p->n_lits * p->n_clause_words * sizeof(uint64_t));
            p->long_clauses = malloc((size_t)(p->n_long ? p->n_long : 1) * p->n_lit_words * sizeof(uint64_t));
            if (fread(p->bin_closure, sizeof(uint64_t), (size_t)p->n_lits * p->n_lit_words, f) != (size_t)p->n_lits * p->n_lit_words) exit(1);
            if (fread(p->sat_closure, sizeof(uint64_t), (size_t)p->n_lits * p->n_clause_words, f) != (size_t)p->n_lits * p->n_clause_words) exit(1);
            if (fread(p->wake_closure, sizeof(uint64_t), (size_t)p->n_lits * p->n_clause_words, f) != (size_t)p->n_lits * p->n_clause_words) exit(1);
            if (p->n_long && fread(p->long_clauses, sizeof(uint64_t), (size_t)p->n_long * p->n_lit_words, f) != (size_t)p->n_long * p->n_lit_words) exit(1);
            init_dense_rows(p);
            p->compiled = 1;
        }
    }
    fclose(f);
}

typedef struct {
    uint64_t ck[MAX_LIT_WORDS];
    uint64_t cs[MAX_CLAUSE_WORDS];
    uint64_t cw[MAX_CLAUSE_WORDS];
} ArgCache;

static void build_arg_cache(const Program *p, int slot, const State *s, ArgCache *out) {
    memset(out, 0, sizeof(*out));
    uint32_t nw = p->n_lit_words;
    uint32_t base = (uint32_t)(slot * W);
    for (int wi = 0; wi < NW; wi++) {
        uint64_t bits = s->w[wi];
        if (wi == NW - 1) bits &= LAST_MASK;
        while (bits) {
            int b = __builtin_ctzll(bits); bits &= bits - 1;
            uint32_t idx = base + (uint32_t)(wi * 64 + b);
            const uint64_t *bc = p->bin_closure + (size_t)idx * nw;
            uint32_t k = 0;
            for (; k + 4 <= nw; k += 4) {
                out->ck[k] |= bc[k];
                out->ck[k + 1] |= bc[k + 1];
                out->ck[k + 2] |= bc[k + 2];
                out->ck[k + 3] |= bc[k + 3];
            }
            for (; k < nw; k++) out->ck[k] |= bc[k];
            uint32_t sl = p->sat_len[idx];
            if (sl) {
                const uint64_t *sc = p->sat_row[idx];
                k = 0;
                for (; k + 4 <= sl; k += 4) {
                    out->cs[k] |= sc[k];
                    out->cs[k + 1] |= sc[k + 1];
                    out->cs[k + 2] |= sc[k + 2];
                    out->cs[k + 3] |= sc[k + 3];
                }
                for (; k < sl; k++) out->cs[k] |= sc[k];
            }
            uint32_t wl = p->wake_len[idx];
            if (wl) {
                const uint64_t *wc = p->wake_row[idx];
                k = 0;
                for (; k + 4 <= wl; k += 4) {
                    out->cw[k] |= wc[k];
                    out->cw[k + 1] |= wc[k + 1];
                    out->cw[k + 2] |= wc[k + 2];
                    out->cw[k + 3] |= wc[k + 3];
                }
                for (; k < wl; k++) out->cw[k] |= wc[k];
            }
        }
    }
}

static const uint64_t POS_MASK = 0x5555555555555555ULL;
static const uint64_t NEG_MASK = 0xAAAAAAAAAAAAAAAAULL;

static inline int eval_prog(const Program *p, const ArgCache *a0, const ArgCache *a1, State *out) {
    uint32_t nw = p->n_lit_words, nc = p->n_clause_words;
    uint64_t known[MAX_LIT_WORDS], falsified[MAX_LIT_WORDS];
    uint64_t satisfied[MAX_CLAUSE_WORDS], pending[MAX_CLAUSE_WORDS];
    if (a1) {
        for (uint32_t k = 0; k < nw; k++) known[k] = p->unit_closed[k] | a0->ck[k] | a1->ck[k];
        for (uint32_t k = 0; k < nc; k++) {
            satisfied[k] = p->unit_sat[k] | a0->cs[k] | a1->cs[k];
            pending[k] = (p->unit_wake[k] | a0->cw[k] | a1->cw[k]) & ~satisfied[k];
        }
    } else {
        for (uint32_t k = 0; k < nw; k++) known[k] = p->unit_closed[k] | a0->ck[k];
        for (uint32_t k = 0; k < nc; k++) {
            satisfied[k] = p->unit_sat[k] | a0->cs[k];
            pending[k] = (p->unit_wake[k] | a0->cw[k]) & ~satisfied[k];
        }
    }
    uint64_t conflict = 0;
    for (uint32_t k = 0; k < nw; k++) {
        uint64_t f = ((known[k] & POS_MASK) << 1) | ((known[k] & NEG_MASK) >> 1);
        falsified[k] = f;
        conflict |= (known[k] & f);
    }
    if (conflict) return 0;
    uint32_t scan_k = 0;
    for (;;) {
        int found = -1;
        for (uint32_t k = scan_k; k < nc; k++) {
            if (pending[k]) {
                int b = __builtin_ctzll(pending[k]);
                pending[k] &= pending[k] - 1;
                found = (int)(k * 64 + b);
                scan_k = k;
                break;
            }
        }
        if (found < 0) break;
        const uint64_t *cl;
        uint32_t cl_nw;
        if (p->pref_prog && (uint32_t)found < p->pref_prog->n_long) {
            cl = p->pref_prog->long_clauses + (size_t)found * p->pref_prog->n_lit_words;
            cl_nw = p->pref_prog->n_lit_words;
        } else {
            uint32_t off = p->pref_prog ? p->pref_prog->n_long : 0U;
            cl = p->long_clauses + (size_t)((uint32_t)found - off) * nw;
            cl_nw = nw;
        }
        int unit_lit = -1, multi = 0;
        for (uint32_t k = 0; k < cl_nw; k++) {
            uint64_t m = cl[k] & ~falsified[k];
            if (m) {
                if (unit_lit >= 0 || (m & (m - 1))) { multi = 1; break; }
                unit_lit = (int)(k * 64 + __builtin_ctzll(m));
            }
        }
        if (multi) continue;
        if (unit_lit < 0) return 0;
        const uint64_t *bc = p->bin_closure + (size_t)unit_lit * nw;
        uint64_t changed = 0;
        for (uint32_t k = 0; k < nw; k++) {
            uint64_t nb = bc[k] & ~known[k];
            if (nb) {
                changed = 1;
                known[k] |= nb;
                uint64_t nf = ((nb & POS_MASK) << 1) | ((nb & NEG_MASK) >> 1);
                falsified[k] |= nf;
                if (known[k] & falsified[k]) return 0;
            }
        }
        if (!changed) continue;
        uint32_t sl = p->sat_len[unit_lit];
        uint32_t wl = p->wake_len[unit_lit];
        const uint64_t *sc = p->sat_row[unit_lit];
        const uint64_t *wc = p->wake_row[unit_lit];
        uint32_t lim = sl > wl ? sl : wl;
        uint32_t new_min = scan_k;
        for (uint32_t k = 0; k < lim; k++) {
            uint64_t sat = satisfied[k] | (k < sl ? sc[k] : 0ULL);
            uint64_t pend = (pending[k] | (k < wl ? wc[k] : 0ULL)) & ~sat;
            satisfied[k] = sat;
            pending[k] = pend;
            if (pend && k < new_min) new_min = k;
        }
        scan_k = new_min;
    }
    for (int k = 0; k < NW_LITS - 1; k++) out->w[k] = known[k];
    out->w[NW_LITS - 1] = known[NW_LITS - 1] & LIT_LAST_MASK;
    if (NW > NW_LITS) {
        out->w[NW - 1] = (((uint64_t)p->res_cm & CM_MASK) << CM_SHIFT);
    } else {
        out->w[NW - 1] |= (((uint64_t)p->res_cm & CM_MASK) << CM_SHIFT);
    }
    return 1;
}

/* Refuse states whose condition set code is not in the table. Files written with
   4-bit codes in bits 60..63 are caught here, since code c then reads as 16 * c. */
static void check_state_codes(const char *path, const State *arr, size_t n) {
    for (size_t i = 0; i < n; i++) {
        if (state_cm(&arr[i]) >= n_masks || (arr[i].w[NW - 1] & ~(LAST_MASK | (CM_MASK << CM_SHIFT)))) {
            fprintf(stderr, "%s: invalid condition set code in state %zu; delete old state files and run the closure again\n",
                    path, i);
            exit(1);
        }
    }
}

static State *load_states(const char *path, size_t *out_n) {
    FILE *f = fopen(path, "rb");
    if (!f) { perror("fopen states"); exit(1); }
    uint64_t n = 0;
    if (fread(&n, 8, 1, f) != 1) exit(1);
    State *arr = malloc((size_t)(n ? n : 1) * sizeof(State));
    if (n && fread(arr, sizeof(State), (size_t)n, f) != (size_t)n) exit(1);
    fclose(f);
    check_state_codes(path, arr, (size_t)n);
    *out_n = (size_t)n;
    return arr;
}

static void save_states(const char *path, const State *arr, size_t n) {
    FILE *f = fopen(path, "wb");
    if (!f) { perror("fopen save"); exit(1); }
    uint64_t n64 = (uint64_t)n;
    fwrite(&n64, 8, 1, f);
    if (n) fwrite(arr, sizeof(State), n, f);
    fclose(f);
}

/* State deduplication hash table */
typedef struct {
    State *slots;
    uint8_t *used;
    size_t cap, mask, len;
} StateSet;

static void ss_init(StateSet *ss, size_t cap_pow2) {
    ss->cap = cap_pow2; ss->mask = cap_pow2 - 1; ss->len = 0;
    ss->slots = malloc(cap_pow2 * sizeof(State));
    ss->used = calloc(cap_pow2, 1);
}
static void ss_free(StateSet *ss) { free(ss->slots); free(ss->used); }
static void ss_grow(StateSet *ss) {
    StateSet nss;
    ss_init(&nss, ss->cap * 2);
    for (size_t i = 0; i < ss->cap; i++) {
        if (ss->used[i]) {
            size_t pos = (size_t)(state_hash_full(&ss->slots[i]) & nss.mask);
            while (nss.used[pos]) pos = (pos + 1) & nss.mask;
            nss.used[pos] = 1;
            nss.slots[pos] = ss->slots[i];
            nss.len++;
        }
    }
    ss_free(ss);
    *ss = nss;
}
static int ss_insert(StateSet *ss, const State *s) {
    if (ss->len * 10 >= ss->cap * 7) ss_grow(ss);
    size_t pos = (size_t)(state_hash_full(s) & ss->mask);
    while (ss->used[pos]) {
        if (state_eq_full(&ss->slots[pos], s)) return 0;
        pos = (pos + 1) & ss->mask;
    }
    ss->used[pos] = 1;
    ss->slots[pos] = *s;
    ss->len++;
    return 1;
}

typedef struct { State s; int pop; } PopState;
static int cmp_pop_desc(const void *a, const void *b) {
    int pa = ((const PopState *)a)->pop, pb = ((const PopState *)b)->pop;
    return (pb > pa) - (pb < pa);
}

typedef struct {
    int tid, n_threads;
    const State *kept;
    const int *kept_pop;
    size_t nk;
    const PopState *batch;
    size_t nb;
    uint8_t *dom_flags;
} ReduceBatchTask;

static void *reduce_batch_worker(void *arg) {
    ReduceBatchTask *t = (ReduceBatchTask *)arg;
    for (size_t i = (size_t)t->tid; i < t->nb; i += (size_t)t->n_threads) {
        const State *cur = &t->batch[i].s;
        int cpop = t->batch[i].pop;
        int dom = 0;
        for (size_t j = 0; j < t->nk; j++) {
            if (t->kept_pop[j] < cpop) break;
            if (state_dominates_fast(&t->kept[j], cur)) { dom = 1; break; }
        }
        t->dom_flags[i] = (uint8_t)dom;
    }
    return NULL;
}

/* Reduce array of states to undominated maximal states (parallelized batch filter) */
static size_t reduce_undominated(State *arr, size_t n, int n_threads) {
    if (n <= 1) return n;
    size_t cap = 1024;
    while (cap < n * 2) cap <<= 1;
    StateSet ss;
    ss_init(&ss, cap);
    PopState *ps = malloc(n * sizeof(PopState));
    size_t u = 0;
    for (size_t i = 0; i < n; i++) {
        if (ss_insert(&ss, &arr[i])) {
            ps[u].s = arr[i];
            ps[u].pop = state_popcnt(&arr[i]);
            u++;
        }
    }
    ss_free(&ss);
    qsort(ps, u, sizeof(PopState), cmp_pop_desc);

    State *kept = malloc(u * sizeof(State));
    int *kept_pop = malloc(u * sizeof(int));
    size_t nk = 0;

    if (n_threads <= 1 || u < 2048) {
        for (size_t i = 0; i < u; i++) {
            const State *cur = &ps[i].s;
            int cpop = ps[i].pop;
            int dom = 0;
            for (size_t j = 0; j < nk; j++) {
                if (kept_pop[j] < cpop) break;
                if (state_dominates_fast(&kept[j], cur)) { dom = 1; break; }
            }
            if (!dom) { kept[nk] = *cur; kept_pop[nk] = cpop; nk++; }
        }
    } else {
        const size_t BATCH = 4096;
        uint8_t *dom_flags = malloc(BATCH);
        ReduceBatchTask *tasks = calloc((size_t)n_threads, sizeof(ReduceBatchTask));
        pthread_t *th = malloc((size_t)n_threads * sizeof(pthread_t));
        for (size_t base = 0; base < u; base += BATCH) {
            size_t nb = (base + BATCH <= u) ? BATCH : (u - base);
            if (nk > 0) {
                for (int t = 0; t < n_threads; t++) {
                    tasks[t].tid = t; tasks[t].n_threads = n_threads;
                    tasks[t].kept = kept; tasks[t].kept_pop = kept_pop; tasks[t].nk = nk;
                    tasks[t].batch = ps + base; tasks[t].nb = nb; tasks[t].dom_flags = dom_flags;
                    pthread_create(&th[t], NULL, reduce_batch_worker, &tasks[t]);
                }
                for (int t = 0; t < n_threads; t++) pthread_join(th[t], NULL);
            } else {
                memset(dom_flags, 0, nb);
            }
            size_t nk_start = nk;
            for (size_t i = 0; i < nb; i++) {
                if (dom_flags[i]) continue;
                const State *cur = &ps[base + i].s;
                int cpop = ps[base + i].pop;
                int dom = 0;
                for (size_t j = nk_start; j < nk; j++) {
                    if (kept_pop[j] < cpop) break;
                    if (state_dominates_fast(&kept[j], cur)) { dom = 1; break; }
                }
                if (!dom) { kept[nk] = *cur; kept_pop[nk] = cpop; nk++; }
            }
        }
        free(th); free(tasks); free(dom_flags);
    }
    memcpy(arr, kept, nk * sizeof(State));
    free(kept); free(kept_pop); free(ps);
    return nk;
}

/* ==================== MODE 1: VERIFY ==================== */
typedef struct {
    const uint32_t *pids;
    uint32_t count;
    uint32_t tid;
    uint32_t nthreads;
} VerifyCompileArgs;

static void *verify_compile_worker(void *arg) {
    VerifyCompileArgs *a = (VerifyCompileArgs *)arg;
    for (uint32_t i = a->tid; i < a->count; i += a->nthreads) {
        compile_program(&progs[a->pids[i]]);
    }
    return NULL;
}

typedef struct {
    uint32_t op_i;
    const uint32_t *idxs;
    uint32_t n_idx;
    uint32_t tid;
    uint32_t nthreads;
    char **lines;
} VerifyBinArgs;

static void *verify_bin_worker(void *arg) {
    VerifyBinArgs *a = (VerifyBinArgs *)arg;
    uint32_t op_i = a->op_i;
    uint32_t n_idx = a->n_idx;
    const uint32_t *idxs = a->idxs;
    typedef struct { uint32_t pid, slot, idx; ArgCache ac; } CacheEntry;
    uint32_t cap = 64, n_cache = 0;
    CacheEntry *cache = malloc(cap * sizeof(CacheEntry));
    for (uint32_t ia = a->tid; ia < n_idx; ia += a->nthreads) {
        uint32_t a_i = idxs[ia];
        uint32_t cm0 = state_cm(&base_states[a_i]);
        for (uint32_t ib = 0; ib < n_idx; ib++) {
            uint32_t b_i = idxs[ib];
            uint32_t cm1 = state_cm(&base_states[b_i]);
            uint32_t pid = ops[op_i].prog_ids[cm0 * n_masks + cm1];
            /* Reserve both slots before taking any pointers. A miss in either
               slot could otherwise invalidate a hit in the other on realloc. */
            if (n_cache + 2 > cap) {
                cap *= 2;
                CacheEntry *grown = realloc(cache, cap * sizeof(CacheEntry));
                if (!grown) { perror("growing verification cache"); exit(1); }
                cache = grown;
            }
            const ArgCache *pa1 = NULL, *pa2 = NULL;
            for (uint32_t c = 0; c < n_cache; c++) {
                if (cache[c].pid == pid && cache[c].slot == 1 && cache[c].idx == a_i) pa1 = &cache[c].ac;
                if (cache[c].pid == pid && cache[c].slot == 2 && cache[c].idx == b_i) pa2 = &cache[c].ac;
            }
            if (!pa1) {
                cache[n_cache].pid = pid; cache[n_cache].slot = 1; cache[n_cache].idx = a_i;
                build_arg_cache(&progs[pid], 1, &base_states[a_i], &cache[n_cache].ac);
                pa1 = &cache[n_cache].ac;
                n_cache++;
            }
            if (!pa2) {
                cache[n_cache].pid = pid; cache[n_cache].slot = 2; cache[n_cache].idx = b_i;
                build_arg_cache(&progs[pid], 2, &base_states[b_i], &cache[n_cache].ac);
                pa2 = &cache[n_cache].ac;
                n_cache++;
            }
            State out;
            char *buf = malloc(512);
            int pos = snprintf(buf, 512, "%u %u %u", op_i, a_i, b_i);
            if (eval_prog(&progs[pid], pa1, pa2, &out)) {
                for (int k = 0; k < NW - 1; k++) {
                    pos += snprintf(buf + pos, (size_t)(512 - pos), " %llu", (unsigned long long)out.w[k]);
                }
                snprintf(buf + pos, (size_t)(512 - pos), " %llu %u\n",
                         (unsigned long long)(out.w[NW - 1] & LAST_MASK), state_cm(&out));
            } else {
                snprintf(buf + pos, (size_t)(512 - pos), " NONE\n");
            }
            a->lines[ia * n_idx + ib] = buf;
        }
    }
    free(cache);
    return NULL;
}

static void run_verify(void) {
    /* Include the first carrier of each condition mask as well as the initial sample. */
    uint32_t first[MAX_COND_MASKS];
    for (uint32_t i = 0; i < n_masks; i++) first[i] = n_base;
    for (uint32_t i = 0; i < n_base; i++) {
        uint32_t cm = state_cm(&base_states[i]);
        if (first[cm] == n_base) first[cm] = i;
    }
    /* Collect all unique compact programs needed by verify and compile them in parallel. */
    uint8_t *seen = calloc(n_progs ? n_progs : 1, 1);
    uint32_t *need = malloc((n_progs ? n_progs : 1) * sizeof(uint32_t));
    uint32_t n_need = 0;
    for (uint32_t op_i = 0; op_i < n_ops; op_i++) {
        if (ops[op_i].arity == 1) {
            for (uint32_t a_i = 0; a_i < n_base; a_i++) {
                if (a_i >= 5 && a_i != first[state_cm(&base_states[a_i])]) continue;
                uint32_t pid = ops[op_i].prog_ids[state_cm(&base_states[a_i])];
                if (!progs[pid].compiled && !seen[pid]) { seen[pid] = 1; need[n_need++] = pid; }
            }
        } else {
            uint32_t idxs[MAX_COND_MASKS + 3], n_idx = 0;
            for (uint32_t i = 0; i < n_base && n_idx < MAX_COND_MASKS + 3; i++) {
                if (i < 3 || i == first[state_cm(&base_states[i])]) idxs[n_idx++] = i;
            }
            for (uint32_t ia = 0; ia < n_idx; ia++) {
                uint32_t cm0 = state_cm(&base_states[idxs[ia]]);
                for (uint32_t ib = 0; ib < n_idx; ib++) {
                    uint32_t cm1 = state_cm(&base_states[idxs[ib]]);
                    uint32_t pid = ops[op_i].prog_ids[cm0 * n_masks + cm1];
                    if (!progs[pid].compiled && !seen[pid]) { seen[pid] = 1; need[n_need++] = pid; }
                }
            }
        }
    }
    /* First compile any shared prefix programs needed by delta programs in parallel. */
    uint8_t *seen_pref = calloc(n_progs ? n_progs : 1, 1);
    uint32_t *need_pref = malloc((n_progs ? n_progs : 1) * sizeof(uint32_t));
    uint32_t n_pref = 0;
    for (uint32_t i = 0; i < n_need; i++) {
        int32_t ppid = progs[need[i]].prefix_pid;
        if (ppid >= 0 && !progs[ppid].compiled && !seen_pref[ppid]) {
            seen_pref[ppid] = 1;
            need_pref[n_pref++] = (uint32_t)ppid;
        }
    }
    if (n_pref > 1) {
        uint32_t nt = n_pref < 4 ? n_pref : 4;
        pthread_t th[4];
        VerifyCompileArgs args[4];
        for (uint32_t t = 0; t < nt; t++) {
            args[t].pids = need_pref; args[t].count = n_pref; args[t].tid = t; args[t].nthreads = nt;
            pthread_create(&th[t], NULL, verify_compile_worker, &args[t]);
        }
        for (uint32_t t = 0; t < nt; t++) pthread_join(th[t], NULL);
    } else if (n_pref == 1) {
        compile_program(&progs[need_pref[0]]);
    }
    free(seen_pref);
    free(need_pref);
    if (n_need > 1) {
        uint32_t nt = n_need < 4 ? n_need : 4;
        pthread_t th[4];
        VerifyCompileArgs args[4];
        for (uint32_t t = 0; t < nt; t++) {
            args[t].pids = need; args[t].count = n_need; args[t].tid = t; args[t].nthreads = nt;
            pthread_create(&th[t], NULL, verify_compile_worker, &args[t]);
        }
        for (uint32_t t = 0; t < nt; t++) pthread_join(th[t], NULL);
    } else if (n_need == 1) {
        compile_program(&progs[need[0]]);
    }
    free(seen);
    free(need);
    for (uint32_t op_i = 0; op_i < n_ops; op_i++) {
        if (ops[op_i].arity == 1) {
            for (uint32_t a_i = 0; a_i < n_base; a_i++) {
                if (a_i >= 5 && a_i != first[state_cm(&base_states[a_i])]) continue;
                uint32_t pid = ops[op_i].prog_ids[state_cm(&base_states[a_i])];
                compile_program(&progs[pid]);
                ArgCache a1;
                build_arg_cache(&progs[pid], 1, &base_states[a_i], &a1);
                State out;
                printf("%u %u", op_i, a_i);
                if (eval_prog(&progs[pid], &a1, NULL, &out)) {
                    for (int k = 0; k < NW - 1; k++) printf(" %llu", (unsigned long long)out.w[k]);
                    printf(" %llu %u\n", (unsigned long long)(out.w[NW - 1] & LAST_MASK), state_cm(&out));
                } else {
                    printf(" NONE\n");
                }
            }
        } else {
            uint32_t idxs[MAX_COND_MASKS + 3];
            uint32_t n_idx = 0;
            for (uint32_t i = 0; i < n_base && n_idx < MAX_COND_MASKS + 3; i++) {
                if (i < 3 || i == first[state_cm(&base_states[i])]) idxs[n_idx++] = i;
            }
            uint32_t total = n_idx * n_idx;
            char **lines = calloc(total ? total : 1, sizeof(char *));
            uint32_t nt = n_idx < 4 ? n_idx : 4;
            if (nt > 1) {
                pthread_t th[4];
                VerifyBinArgs args[4];
                for (uint32_t t = 0; t < nt; t++) {
                    args[t].op_i = op_i; args[t].idxs = idxs; args[t].n_idx = n_idx;
                    args[t].tid = t; args[t].nthreads = nt; args[t].lines = lines;
                    pthread_create(&th[t], NULL, verify_bin_worker, &args[t]);
                }
                for (uint32_t t = 0; t < nt; t++) pthread_join(th[t], NULL);
            } else if (nt == 1) {
                VerifyBinArgs a = {op_i, idxs, n_idx, 0, 1, lines};
                verify_bin_worker(&a);
            }
            for (uint32_t k = 0; k < total; k++) {
                fputs(lines[k], stdout);
                free(lines[k]);
            }
            free(lines);
        }
    }
}

/* ==================== MODE 2: UNARY_FIX ==================== */
typedef struct {
    int tid, n_threads;
    const State *frontier;
    size_t n_front;
    State *out_buf;
    size_t out_len, out_cap;
} UnaryTask;

static void *unary_worker(void *arg) {
    UnaryTask *t = (UnaryTask *)arg;
    for (size_t i = (size_t)t->tid; i < t->n_front; i += (size_t)t->n_threads) {
        const State *s = &t->frontier[i];
        uint32_t cm = state_cm(s);
        for (uint32_t op = 0; op < n_ops; op++) {
            if (ops[op].arity != 1) continue;
            uint32_t pid = ops[op].prog_ids[cm];
            ArgCache a1;
            build_arg_cache(&progs[pid], 1, s, &a1);
            State out;
            if (eval_prog(&progs[pid], &a1, NULL, &out)) {
                if (t->out_len == t->out_cap) {
                    t->out_cap = t->out_cap ? t->out_cap * 2 : 4096;
                    t->out_buf = realloc(t->out_buf, t->out_cap * sizeof(State));
                }
                t->out_buf[t->out_len++] = out;
            }
        }
    }
    return NULL;
}

static void run_unary_fix(const char *in_path, const char *out_path, int n_threads) {
    size_t n_cur = 0;
    State *cur = load_states(in_path, &n_cur);
    n_cur = reduce_undominated(cur, n_cur, n_threads);

    StateSet seen;
    size_t cap = 4096;
    while (cap < n_cur * 4) cap <<= 1;
    ss_init(&seen, cap);
    for (size_t i = 0; i < n_cur; i++) ss_insert(&seen, &cur[i]);

    State *front = malloc((n_cur ? n_cur : 1) * sizeof(State));
    memcpy(front, cur, n_cur * sizeof(State));
    size_t n_front = n_cur;

    int round = 0;
    while (n_front > 0) {
        round++;
        double t0 = now_sec();
        UnaryTask *tasks = calloc((size_t)n_threads, sizeof(UnaryTask));
        pthread_t *th = malloc((size_t)n_threads * sizeof(pthread_t));
        for (int t = 0; t < n_threads; t++) {
            tasks[t].tid = t; tasks[t].n_threads = n_threads;
            tasks[t].frontier = front; tasks[t].n_front = n_front;
            pthread_create(&th[t], NULL, unary_worker, &tasks[t]);
        }
        size_t tot_new = 0;
        for (int t = 0; t < n_threads; t++) { pthread_join(th[t], NULL); tot_new += tasks[t].out_len; }
        free(th);

        State *cand = malloc((tot_new ? tot_new : 1) * sizeof(State));
        size_t nc = 0;
        for (int t = 0; t < n_threads; t++) {
            for (size_t k = 0; k < tasks[t].out_len; k++) {
                if (ss_insert(&seen, &tasks[t].out_buf[k])) cand[nc++] = tasks[t].out_buf[k];
            }
            free(tasks[t].out_buf);
        }
        free(tasks);
        free(front);
        if (nc == 0) { free(cand); break; }

        size_t old_cur = n_cur;
        cur = realloc(cur, (n_cur + nc) * sizeof(State));
        memcpy(cur + n_cur, cand, nc * sizeof(State));
        n_cur = reduce_undominated(cur, n_cur + nc, n_threads);
        /* Next frontier = newly surviving states from cand */
        /* Build fast hash of cur to filter cand */
        StateSet cur_set;
        size_t ccap = 4096;
        while (ccap < n_cur * 4) ccap <<= 1;
        ss_init(&cur_set, ccap);
        for (size_t i = 0; i < n_cur; i++) ss_insert(&cur_set, &cur[i]);
        front = malloc((nc ? nc : 1) * sizeof(State));
        n_front = 0;
        for (size_t i = 0; i < nc; i++) {
            /* check if cand[i] is in cur_set */
            size_t pos = (size_t)(state_hash_full(&cand[i]) & cur_set.mask);
            while (cur_set.used[pos]) {
                if (state_eq_full(&cur_set.slots[pos], &cand[i])) { front[n_front++] = cand[i]; break; }
                pos = (pos + 1) & cur_set.mask;
            }
        }
        ss_free(&cur_set);
        free(cand);
        fprintf(stderr, "Unary round %d: prev=%zu, new_uniq=%zu -> undom=%zu (next_front=%zu) in %.2fs\n",
                round, old_cur, nc, n_cur, n_front, now_sec() - t0);
    }
    ss_free(&seen);
    save_states(out_path, cur, n_cur);
    free(cur);
}

/* ==================== MODE 3: DEPTH1 ==================== */
typedef struct {
    int tid, n_threads;
    ArgCache **bc1, **bc2;
    State *out_buf;
    size_t out_len, out_cap;
} Depth1Task;

static void *depth1_worker(void *arg) {
    Depth1Task *t = (Depth1Task *)arg;
    for (uint32_t a = (uint32_t)t->tid; a < n_base; a += (uint32_t)t->n_threads) {
        uint32_t cm0 = state_cm(&base_states[a]);
        /* Unary */
        for (uint32_t op = 0; op < n_ops; op++) {
            if (ops[op].arity != 1) continue;
            uint32_t pid = ops[op].prog_ids[cm0];
            ArgCache a1;
            build_arg_cache(&progs[pid], 1, &base_states[a], &a1);
            State out;
            if (eval_prog(&progs[pid], &a1, NULL, &out)) {
                if (t->out_len == t->out_cap) {
                    t->out_cap = t->out_cap ? t->out_cap * 2 : 16384;
                    t->out_buf = realloc(t->out_buf, t->out_cap * sizeof(State));
                }
                t->out_buf[t->out_len++] = out;
            }
        }
        /* Binary */
        for (uint32_t op = 0; op < n_ops; op++) {
            if (ops[op].arity != 2) continue;
            for (uint32_t b = 0; b < n_base; b++) {
                uint32_t cm1 = state_cm(&base_states[b]);
                uint32_t pid = ops[op].prog_ids[cm0 * n_masks + cm1];
                State out;
                if (eval_prog(&progs[pid], &t->bc1[pid][a], &t->bc2[pid][b], &out)) {
                    if (t->out_len == t->out_cap) {
                        t->out_cap = t->out_cap ? t->out_cap * 2 : 16384;
                        t->out_buf = realloc(t->out_buf, t->out_cap * sizeof(State));
                    }
                    t->out_buf[t->out_len++] = out;
                }
            }
        }
    }
    return NULL;
}

static void run_depth1(const char *out_path, int n_threads) {
    double t0 = now_sec();
    ArgCache **bc1 = calloc(n_progs, sizeof(ArgCache *));
    ArgCache **bc2 = calloc(n_progs, sizeof(ArgCache *));
    for (uint32_t pid = 0; pid < n_progs; pid++) {
        if (progs[pid].arity == 2) {
            bc1[pid] = malloc(n_base * sizeof(ArgCache));
            bc2[pid] = malloc(n_base * sizeof(ArgCache));
            for (uint32_t z = 0; z < n_base; z++) {
                build_arg_cache(&progs[pid], 1, &base_states[z], &bc1[pid][z]);
                build_arg_cache(&progs[pid], 2, &base_states[z], &bc2[pid][z]);
            }
        }
    }
    Depth1Task *tasks = calloc((size_t)n_threads, sizeof(Depth1Task));
    pthread_t *th = malloc((size_t)n_threads * sizeof(pthread_t));
    for (int t = 0; t < n_threads; t++) {
        tasks[t].tid = t; tasks[t].n_threads = n_threads;
        tasks[t].bc1 = bc1; tasks[t].bc2 = bc2;
        pthread_create(&th[t], NULL, depth1_worker, &tasks[t]);
    }
    size_t tot = n_base;
    for (int t = 0; t < n_threads; t++) { pthread_join(th[t], NULL); tot += tasks[t].out_len; }
    free(th);
    State *all = malloc(tot * sizeof(State));
    memcpy(all, base_states, n_base * sizeof(State));
    size_t pos = n_base;
    for (int t = 0; t < n_threads; t++) {
        memcpy(all + pos, tasks[t].out_buf, tasks[t].out_len * sizeof(State));
        pos += tasks[t].out_len;
        free(tasks[t].out_buf);
    }
    free(tasks);
    for (uint32_t pid = 0; pid < n_progs; pid++) { free(bc1[pid]); free(bc2[pid]); }
    free(bc1); free(bc2);
    double t1 = now_sec();
    size_t nk = reduce_undominated(all, tot, n_threads);
    fprintf(stderr, "Depth1: raw=%zu (%.2fs) -> undom=%zu (%.2fs)\n", tot, t1 - t0, nk, now_sec() - t1);
    save_states(out_path, all, nk);
    free(all);
}

/* ==================== MODE 4: ENUM3 (exact minimal unwitnessed size 1, 2, 3) ==================== */
typedef struct {
    int tid, n_threads;
    const uint64_t *lit_bits; /* [W * n_words] */
    size_t n_words;
    const uint8_t *wit1;
    const uint8_t *wit2; /* [W * W] */
    uint16_t *out3;
    size_t len3, cap3;
} Enum3Task;

static void *enum3_worker(void *arg) {
    Enum3Task *t = (Enum3Task *)arg;
    size_t nw = t->n_words;
    uint64_t *and_vals = malloc(nw * sizeof(uint64_t));
    uint32_t *and_idx = malloc(nw * sizeof(uint32_t));

    for (int i = t->tid; i < W; i += t->n_threads) {
        if (!t->wit1[i]) continue;
        const uint64_t *bi = t->lit_bits + (size_t)i * nw;
        for (int j = i + 1; j < W; j++) {
            if ((i >> 1) == (j >> 1)) continue;
            if (!t->wit2[i * W + j]) continue;
            const uint64_t *bj = t->lit_bits + (size_t)j * nw;
            size_t nz = 0;
            for (size_t w = 0; w < nw; w++) {
                uint64_t v = bi[w] & bj[w];
                if (v) { and_vals[nz] = v; and_idx[nz] = (uint32_t)w; nz++; }
            }
            for (int k = j + 1; k < W; k++) {
                if ((k >> 1) == (i >> 1) || (k >> 1) == (j >> 1)) continue;
                if (!t->wit2[i * W + k] || !t->wit2[j * W + k]) continue;
                const uint64_t *bk = t->lit_bits + (size_t)k * nw;
                int hit = 0;
                for (size_t p = 0; p < nz; p++) {
                    if (and_vals[p] & bk[and_idx[p]]) { hit = 1; break; }
                }
                if (!hit) {
                    if (t->len3 + 3 > t->cap3) {
                        t->cap3 = t->cap3 ? t->cap3 * 2 : 65536 * 3;
                        t->out3 = realloc(t->out3, t->cap3 * sizeof(uint16_t));
                    }
                    t->out3[t->len3++] = (uint16_t)i;
                    t->out3[t->len3++] = (uint16_t)j;
                    t->out3[t->len3++] = (uint16_t)k;
                }
            }
        }
    }
    free(and_vals); free(and_idx);
    return NULL;
}

static void run_enum3(const char *states_path, const char *out_prefix, int n_threads) {
    double t0 = now_sec();
    size_t n_st = 0;
    State *st = load_states(states_path, &n_st);
    size_t nw = (n_st + 63) / 64;
    uint64_t *lit_bits = calloc((size_t)W * nw, sizeof(uint64_t));
    for (size_t s = 0; s < n_st; s++) {
        uint64_t mask = 1ULL << (s & 63);
        size_t wi = s >> 6;
        for (int k = 0; k < NW; k++) {
            uint64_t bits = st[s].w[k];
            if (k == NW - 1) bits &= LAST_MASK;
            while (bits) {
                int b = __builtin_ctzll(bits); bits &= bits - 1;
                int l = k * 64 + b;
                lit_bits[(size_t)l * nw + wi] |= mask;
            }
        }
    }
    free(st);

    uint8_t wit1[W];
    size_t unw1 = 0;
    for (int i = 0; i < W; i++) {
        int hit = 0;
        const uint64_t *bi = lit_bits + (size_t)i * nw;
        for (size_t w = 0; w < nw; w++) if (bi[w]) { hit = 1; break; }
        wit1[i] = (uint8_t)hit;
        if (!hit) unw1++;
    }

    uint8_t *wit2 = calloc(W * W, 1);
    uint16_t *unw2_buf = malloc((size_t)W * W * sizeof(uint16_t));
    size_t unw2 = 0;
    for (int i = 0; i < W; i++) {
        if (!wit1[i]) continue;
        const uint64_t *bi = lit_bits + (size_t)i * nw;
        for (int j = i + 1; j < W; j++) {
            if ((i >> 1) == (j >> 1) || !wit1[j]) continue;
            const uint64_t *bj = lit_bits + (size_t)j * nw;
            int hit = 0;
            for (size_t w = 0; w < nw; w++) if (bi[w] & bj[w]) { hit = 1; break; }
            if (hit) { wit2[i * W + j] = 1; wit2[j * W + i] = 1; }
            else { unw2_buf[2 * unw2] = (uint16_t)i; unw2_buf[2 * unw2 + 1] = (uint16_t)j; unw2++; }
        }
    }

    Enum3Task *tasks = calloc((size_t)n_threads, sizeof(Enum3Task));
    pthread_t *th = malloc((size_t)n_threads * sizeof(pthread_t));
    for (int t = 0; t < n_threads; t++) {
        tasks[t].tid = t; tasks[t].n_threads = n_threads;
        tasks[t].lit_bits = lit_bits; tasks[t].n_words = nw;
        tasks[t].wit1 = wit1; tasks[t].wit2 = wit2;
        pthread_create(&th[t], NULL, enum3_worker, &tasks[t]);
    }
    size_t unw3 = 0;
    for (int t = 0; t < n_threads; t++) { pthread_join(th[t], NULL); unw3 += tasks[t].len3 / 3; }
    free(th);

    char p2[512], p3[512];
    snprintf(p2, sizeof(p2), "%s_unw2.bin", out_prefix);
    snprintf(p3, sizeof(p3), "%s_unw3.bin", out_prefix);
    FILE *f2 = fopen(p2, "wb"); fwrite(unw2_buf, 2, unw2 * 2, f2); fclose(f2);
    FILE *f3 = fopen(p3, "wb");
    for (int t = 0; t < n_threads; t++) {
        if (tasks[t].len3) fwrite(tasks[t].out3, 2, tasks[t].len3, f3);
        free(tasks[t].out3);
    }
    fclose(f3);
    free(tasks); free(unw2_buf); free(wit2); free(lit_bits);
    fprintf(stderr, "Enum3 rows=%zu -> Size 1=%zu, Size 2=%zu, Size 3=%zu in %.2fs\n",
            n_st, unw1, unw2, unw3, now_sec() - t0);
}

/* ==================== INVERTED INDEX FOR SIEVE3 & EQUIV3 ==================== */
typedef struct { uint16_t lit; uint32_t qid; } IdxEntry;
typedef struct {
    uint32_t q2_off[W + 1];
    IdxEntry *q2_entries;
    uint32_t q3_off[W * W + 1];
    IdxEntry *q3_entries;
    uint64_t q2_mask[W][NW];
    uint64_t q3_pair_mask[W][NW];
    uint64_t active_a[NW];
    uint32_t n2, n3;
} QueryIndex;

static void build_index(QueryIndex *qi, const uint16_t *l2, uint32_t n2, const uint16_t *l3, uint32_t n3, uint32_t qid_off3) {
    memset(qi->q2_mask, 0, sizeof(qi->q2_mask));
    memset(qi->q3_pair_mask, 0, sizeof(qi->q3_pair_mask));
    memset(qi->active_a, 0, sizeof(qi->active_a));
    qi->n2 = n2; qi->n3 = n3;
    uint32_t *c2 = calloc(W, sizeof(uint32_t));
    uint32_t *c3 = calloc(W * W, sizeof(uint32_t));
    for (uint32_t i = 0; i < n2; i++) {
        uint16_t a = l2[2 * i], b = l2[2 * i + 1];
        c2[a]++;
        qi->q2_mask[a][b >> 6] |= 1ULL << (b & 63);
        qi->active_a[a >> 6] |= 1ULL << (a & 63);
    }
    for (uint32_t i = 0; i < n3; i++) {
        uint16_t a = l3[3 * i], b = l3[3 * i + 1];
        c3[(uint32_t)a * W + b]++;
        qi->q3_pair_mask[a][b >> 6] |= 1ULL << (b & 63);
        qi->active_a[a >> 6] |= 1ULL << (a & 63);
    }
    qi->q2_off[0] = 0;
    for (int a = 0; a < W; a++) qi->q2_off[a + 1] = qi->q2_off[a] + c2[a];
    qi->q3_off[0] = 0;
    for (int ab = 0; ab < W * W; ab++) qi->q3_off[ab + 1] = qi->q3_off[ab] + c3[ab];
    qi->q2_entries = malloc((size_t)(n2 ? n2 : 1) * sizeof(IdxEntry));
    qi->q3_entries = malloc((size_t)(n3 ? n3 : 1) * sizeof(IdxEntry));
    memset(c2, 0, W * sizeof(uint32_t));
    memset(c3, 0, W * W * sizeof(uint32_t));
    for (uint32_t i = 0; i < n2; i++) {
        uint16_t a = l2[2 * i], b = l2[2 * i + 1];
        uint32_t pos = qi->q2_off[a] + c2[a]++;
        qi->q2_entries[pos].lit = b; qi->q2_entries[pos].qid = i;
    }
    for (uint32_t i = 0; i < n3; i++) {
        uint16_t a = l3[3 * i], b = l3[3 * i + 1], c = l3[3 * i + 2];
        uint32_t ab = (uint32_t)a * W + b;
        uint32_t pos = qi->q3_off[ab] + c3[ab]++;
        qi->q3_entries[pos].lit = c; qi->q3_entries[pos].qid = qid_off3 + i;
    }
    free(c2); free(c3);
}
static void free_index(QueryIndex *qi) { free(qi->q2_entries); free(qi->q3_entries); }

static int index_hit_and_cover(const QueryIndex *qi, const State *st, uint8_t *covered) {
    int newly_covered = 0;
    for (int wa = 0; wa < NW; wa++) {
        uint64_t abits = st->w[wa] & qi->active_a[wa];
        if (wa == NW - 1) abits &= LAST_MASK;
        while (abits) {
            int ba = __builtin_ctzll(abits); abits &= abits - 1;
            uint16_t a = (uint16_t)(wa * 64 + ba);
            /* Size-2 fast check */
            int any2 = 0;
            for (int wb = wa; wb < NW; wb++) {
                uint64_t m = st->w[wb] & qi->q2_mask[a][wb];
                if (wb == NW - 1) m &= LAST_MASK;
                if (m) { any2 = 1; break; }
            }
            if (any2) {
                for (uint32_t k = qi->q2_off[a]; k < qi->q2_off[a + 1]; k++) {
                    uint32_t qid = qi->q2_entries[k].qid;
                    if (!__atomic_load_n(&covered[qid], __ATOMIC_RELAXED) && state_has_lit(st, qi->q2_entries[k].lit)) {
                        __atomic_store_n(&covered[qid], 1, __ATOMIC_RELAXED);
                        newly_covered = 1;
                    }
                }
            }
            /* Size-3 fast bitmask-filtered check */
            uint32_t rb = (uint32_t)a * W;
            for (int wb = wa; wb < NW; wb++) {
                uint64_t bbits = st->w[wb] & qi->q3_pair_mask[a][wb];
                if (wb == NW - 1) bbits &= LAST_MASK;
                while (bbits) {
                    int bb = __builtin_ctzll(bbits); bbits &= bbits - 1;
                    uint16_t b = (uint16_t)(wb * 64 + bb);
                    uint32_t bucket = rb + b;
                    for (uint32_t k = qi->q3_off[bucket]; k < qi->q3_off[bucket + 1]; k++) {
                        uint32_t qid = qi->q3_entries[k].qid;
                        if (!__atomic_load_n(&covered[qid], __ATOMIC_RELAXED) && state_has_lit(st, qi->q3_entries[k].lit)) {
                            __atomic_store_n(&covered[qid], 1, __ATOMIC_RELAXED);
                            newly_covered = 1;
                        }
                    }
                }
            }
        }
    }
    return newly_covered;
}

/* ==================== MODE 5: SIEVE3 ==================== */
typedef struct { ArgCache *arr; uint32_t n; } CacheList;

static void dedup_cache_list_arr(const Program *p, int slot, const State *states, size_t n_st, uint32_t cm_want, CacheList *out) {
    ArgCache *tmp = malloc((size_t)(n_st ? n_st : 1) * sizeof(ArgCache));
    uint32_t cnt = 0;
    for (size_t z = 0; z < n_st; z++) {
        if (state_cm(&states[z]) != cm_want) continue;
        ArgCache c;
        build_arg_cache(p, slot, &states[z], &c);
        int dup = 0;
        for (uint32_t k = 0; k < cnt; k++) {
            if (memcmp(&tmp[k], &c, sizeof(ArgCache)) == 0) { dup = 1; break; }
        }
        if (!dup) tmp[cnt++] = c;
    }
    out->arr = realloc(tmp, (size_t)(cnt ? cnt : 1) * sizeof(ArgCache));
    out->n = cnt;
}

typedef struct {
    int tid, n_threads, both_dirs;
    const State *A;
    size_t nA;
    const CacheList *B_slot1, *B_slot2;
    const QueryIndex *qi;
    uint8_t *covered;
    State *out_buf;
    size_t out_len, out_cap;
    size_t evals;
} SieveTask;

static void *sieve_worker(void *arg) {
    SieveTask *t = (SieveTask *)arg;
    for (size_t i = (size_t)t->tid; i < t->nA; i += (size_t)t->n_threads) {
        const State *s = &t->A[i];
        uint32_t cm = state_cm(s);
        for (uint32_t op = 0; op < n_ops; op++) {
            if (ops[op].arity != 2) continue;
            for (uint32_t cm2 = 0; cm2 < n_masks; cm2++) {
                uint32_t pid_l = ops[op].prog_ids[cm * n_masks + cm2];
                const CacheList *cl2 = &t->B_slot2[pid_l * n_masks + cm2];
                if (cl2->n) {
                    ArgCache a1;
                    build_arg_cache(&progs[pid_l], 1, s, &a1);
                    for (uint32_t z = 0; z < cl2->n; z++) {
                        State out;
                        t->evals++;
                        if (eval_prog(&progs[pid_l], &a1, &cl2->arr[z], &out)) {
                            if (index_hit_and_cover(t->qi, &out, t->covered)) {
                                if (t->out_len == t->out_cap) {
                                    t->out_cap = t->out_cap ? t->out_cap * 2 : 1024;
                                    t->out_buf = realloc(t->out_buf, t->out_cap * sizeof(State));
                                }
                                t->out_buf[t->out_len++] = out;
                            }
                        }
                    }
                }
                if (t->both_dirs) {
                    uint32_t pid_r = ops[op].prog_ids[cm2 * n_masks + cm];
                    const CacheList *cl1 = &t->B_slot1[pid_r * n_masks + cm2];
                    if (cl1->n) {
                        ArgCache a2;
                        build_arg_cache(&progs[pid_r], 2, s, &a2);
                        for (uint32_t z = 0; z < cl1->n; z++) {
                            State out;
                            t->evals++;
                            if (eval_prog(&progs[pid_r], &cl1->arr[z], &a2, &out)) {
                                if (index_hit_and_cover(t->qi, &out, t->covered)) {
                                    if (t->out_len == t->out_cap) {
                                        t->out_cap = t->out_cap ? t->out_cap * 2 : 1024;
                                        t->out_buf = realloc(t->out_buf, t->out_cap * sizeof(State));
                                    }
                                    t->out_buf[t->out_len++] = out;
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    return NULL;
}

static void run_sieve3(const char *a_path, const char *b_path, const char *t_prefix, const char *out_path, int both_dirs, int n_threads) {
    double t0 = now_sec();
    size_t nA = 0, nB = 0;
    State *A = load_states(a_path, &nA);
    State *B = load_states(b_path, &nB);

    char p2[512], p3[512];
    snprintf(p2, sizeof(p2), "%s_cons2.bin", t_prefix);
    snprintf(p3, sizeof(p3), "%s_cons3.bin", t_prefix);
    FILE *f2 = fopen(p2, "rb"); fseek(f2, 0, SEEK_END); size_t sz2 = (size_t)ftell(f2); rewind(f2);
    uint16_t *l2 = malloc(sz2 ? sz2 : 2); if (sz2) if (fread(l2, 1, sz2, f2) != sz2) exit(1); fclose(f2);
    FILE *f3 = fopen(p3, "rb"); fseek(f3, 0, SEEK_END); size_t sz3 = (size_t)ftell(f3); rewind(f3);
    uint16_t *l3 = malloc(sz3 ? sz3 : 2); if (sz3) if (fread(l3, 1, sz3, f3) != sz3) exit(1); fclose(f3);
    uint32_t n2 = (uint32_t)(sz2 / 4), n3 = (uint32_t)(sz3 / 6);

    QueryIndex qi;
    build_index(&qi, l2, n2, l3, n3, n2);
    free(l2); free(l3);
    uint8_t *covered = calloc((size_t)(n2 + n3 ? n2 + n3 : 1), 1);

    CacheList *B1 = calloc((size_t)n_progs * n_masks, sizeof(CacheList));
    CacheList *B2 = calloc((size_t)n_progs * n_masks, sizeof(CacheList));
    for (uint32_t pid = 0; pid < n_progs; pid++) {
        if (progs[pid].arity == 2) {
            for (uint32_t cm2 = 0; cm2 < n_masks; cm2++) {
                dedup_cache_list_arr(&progs[pid], 2, B, nB, cm2, &B2[pid * n_masks + cm2]);
                if (both_dirs) dedup_cache_list_arr(&progs[pid], 1, B, nB, cm2, &B1[pid * n_masks + cm2]);
            }
        }
    }

    SieveTask *tasks = calloc((size_t)n_threads, sizeof(SieveTask));
    pthread_t *th = malloc((size_t)n_threads * sizeof(pthread_t));
    for (int t = 0; t < n_threads; t++) {
        tasks[t].tid = t; tasks[t].n_threads = n_threads; tasks[t].both_dirs = both_dirs;
        tasks[t].A = A; tasks[t].nA = nA; tasks[t].B_slot1 = B1; tasks[t].B_slot2 = B2;
        tasks[t].qi = &qi; tasks[t].covered = covered;
        pthread_create(&th[t], NULL, sieve_worker, &tasks[t]);
    }
    size_t tot_hits = 0, tot_evals = 0;
    for (int t = 0; t < n_threads; t++) {
        pthread_join(th[t], NULL);
        tot_hits += tasks[t].out_len;
        tot_evals += tasks[t].evals;
    }
    free(th);
    State *hits = malloc((tot_hits ? tot_hits : 1) * sizeof(State));
    size_t pos = 0;
    for (int t = 0; t < n_threads; t++) {
        if (tasks[t].out_len) memcpy(hits + pos, tasks[t].out_buf, tasks[t].out_len * sizeof(State));
        pos += tasks[t].out_len;
        free(tasks[t].out_buf);
    }
    free(tasks);
    size_t nk = reduce_undominated(hits, tot_hits, n_threads);
    save_states(out_path, hits, nk);
    fprintf(stderr, "Sieve3 A=%zu B=%zu targets=(%u,%u): evals=%zu hits=%zu -> uniq_undom=%zu in %.2fs\n",
            nA, nB, n2, n3, tot_evals, tot_hits, nk, now_sec() - t0);
    free(covered); free(hits); free(A); free(B); free_index(&qi);
    for (uint32_t i = 0; i < n_progs * n_masks; i++) { free(B1[i].arr); free(B2[i].arr); }
    free(B1); free(B2);
}

/* ==================== MODE 6: EQUIV3 ==================== */
typedef struct { uint32_t u, v; } Edge;
typedef struct { Edge *buf; size_t len, cap; } EdgeVec;

static inline void push_edge(EdgeVec *ev, uint32_t u, uint32_t v) {
    if (ev->len == ev->cap) {
        ev->cap = ev->cap ? ev->cap * 2 : 65536;
        ev->buf = realloc(ev->buf, ev->cap * sizeof(Edge));
    }
    ev->buf[ev->len].u = u; ev->buf[ev->len].v = v; ev->len++;
}

#define ST_HT_SIZE 4096
#define ST_HT_MASK (ST_HT_SIZE - 1)
typedef struct { State st; uint32_t gen; } StSlot;

static inline int st_insert(StSlot *ht, uint32_t gen, const State *s) {
    uint32_t idx = (uint32_t)(state_hash_lits(s) & ST_HT_MASK);
    for (uint32_t step = 0; step < ST_HT_SIZE; step++) {
        uint32_t pos = (idx + step) & ST_HT_MASK;
        if (ht[pos].gen != gen) { ht[pos].st = *s; ht[pos].gen = gen; return 1; }
        if (state_eq_lits(&ht[pos].st, s)) return 0;
    }
    return 1;
}

typedef struct {
    int tid, n_threads;
    uint32_t n_queries;
    const State *q_cl;
    const QueryIndex *qi;
    const CacheList *u1, *u2;
    EdgeVec ev;
} EquivTask;

static void check_equiv_state(uint32_t i, const State *st, const QueryIndex *qi, uint32_t *seen_gen, uint32_t gen, EdgeVec *ev) {
    uint16_t lits[W];
    int m = 0;
    for (int wi = 0; wi < NW; wi++) {
        uint64_t bits = st->w[wi];
        if (wi == NW - 1) bits &= LAST_MASK;
        while (bits) {
            int b = __builtin_ctzll(bits); bits &= bits - 1;
            lits[m++] = (uint16_t)(wi * 64 + b);
        }
    }
    for (int p = 0; p < m; p++) {
        uint16_t a = lits[p];
        for (uint32_t k = qi->q2_off[a]; k < qi->q2_off[a + 1]; k++) {
            if (state_has_lit(st, qi->q2_entries[k].lit)) {
                uint32_t j = qi->q2_entries[k].qid;
                if (j != i && seen_gen[j] != gen) { seen_gen[j] = gen; push_edge(ev, i, j); }
            }
        }
        uint32_t rb = (uint32_t)a * W;
        for (int q = p + 1; q < m; q++) {
            uint32_t bucket = rb + lits[q];
            for (uint32_t k = qi->q3_off[bucket]; k < qi->q3_off[bucket + 1]; k++) {
                if (state_has_lit(st, qi->q3_entries[k].lit)) {
                    uint32_t j = qi->q3_entries[k].qid;
                    if (j != i && seen_gen[j] != gen) { seen_gen[j] = gen; push_edge(ev, i, j); }
                }
            }
        }
    }
}

static void *equiv_worker(void *arg) {
    EquivTask *t = (EquivTask *)arg;
    uint32_t *seen_gen = calloc(t->n_queries, sizeof(uint32_t));
    StSlot *ht = calloc(ST_HT_SIZE, sizeof(StSlot));
    uint32_t gen = 0;
    for (uint32_t i = (uint32_t)t->tid; i < t->n_queries; i += (uint32_t)t->n_threads) {
        gen++;
        const State *s = &t->q_cl[i];
        uint32_t cm = state_cm(s);
        st_insert(ht, gen, s);
        check_equiv_state(i, s, t->qi, seen_gen, gen, &t->ev);
        for (uint32_t op = 0; op < n_ops; op++) {
            if (ops[op].arity != 1) continue;
            uint32_t pid = ops[op].prog_ids[cm];
            ArgCache a1;
            build_arg_cache(&progs[pid], 1, s, &a1);
            State out;
            if (eval_prog(&progs[pid], &a1, NULL, &out)) {
                if (st_insert(ht, gen, &out)) check_equiv_state(i, &out, t->qi, seen_gen, gen, &t->ev);
            }
        }
        for (uint32_t op = 0; op < n_ops; op++) {
            if (ops[op].arity != 2) continue;
            for (uint32_t cm2 = 0; cm2 < n_masks; cm2++) {
                uint32_t pid_l = ops[op].prog_ids[cm * n_masks + cm2];
                const CacheList *cl2 = &t->u2[pid_l * n_masks + cm2];
                if (cl2->n || cm2 == cm) {
                    ArgCache a1;
                    build_arg_cache(&progs[pid_l], 1, s, &a1);
                    for (uint32_t z = 0; z < cl2->n; z++) {
                        State out;
                        if (eval_prog(&progs[pid_l], &a1, &cl2->arr[z], &out)) {
                            if (st_insert(ht, gen, &out)) check_equiv_state(i, &out, t->qi, seen_gen, gen, &t->ev);
                        }
                    }
                    if (cm2 == cm) {
                        ArgCache a2;
                        build_arg_cache(&progs[pid_l], 2, s, &a2);
                        State out;
                        if (eval_prog(&progs[pid_l], &a1, &a2, &out)) {
                            if (st_insert(ht, gen, &out)) check_equiv_state(i, &out, t->qi, seen_gen, gen, &t->ev);
                        }
                    }
                }
                uint32_t pid_r = ops[op].prog_ids[cm2 * n_masks + cm];
                const CacheList *cl1 = &t->u1[pid_r * n_masks + cm2];
                if (cl1->n) {
                    ArgCache a2;
                    build_arg_cache(&progs[pid_r], 2, s, &a2);
                    for (uint32_t z = 0; z < cl1->n; z++) {
                        State out;
                        if (eval_prog(&progs[pid_r], &cl1->arr[z], &a2, &out)) {
                            if (st_insert(ht, gen, &out)) check_equiv_state(i, &out, t->qi, seen_gen, gen, &t->ev);
                        }
                    }
                }
            }
        }
    }
    free(seen_gen); free(ht);
    return NULL;
}

static void run_equiv3(const char *q_path, const char *out_path, int n_threads) {
    double t0 = now_sec();
    FILE *fq = fopen(q_path, "rb");
    if (!fq) { perror("fopen queries"); exit(1); }
    uint32_t nq = 0, n2 = 0, n3 = 0;
    if (fread(&nq, 4, 1, fq) != 1) exit(1);
    if (fread(&n2, 4, 1, fq) != 1) exit(1);
    if (fread(&n3, 4, 1, fq) != 1) exit(1);
    /* Layout: first n2 size-2 queries, then n3 size-3 queries (nq == n2 + n3) */
    uint16_t *l2 = malloc((size_t)(n2 ? n2 : 1) * 2 * sizeof(uint16_t));
    uint16_t *l3 = malloc((size_t)(n3 ? n3 : 1) * 3 * sizeof(uint16_t));
    if (n2 && fread(l2, 2, (size_t)n2 * 2, fq) != (size_t)n2 * 2) exit(1);
    if (n3 && fread(l3, 2, (size_t)n3 * 3, fq) != (size_t)n3 * 3) exit(1);
    State *q_cl = malloc((size_t)(nq ? nq : 1) * sizeof(State));
    if (nq && fread(q_cl, sizeof(State), nq, fq) != nq) exit(1);
    fclose(fq);
    check_state_codes(q_path, q_cl, nq);

    QueryIndex qi;
    build_index(&qi, l2, n2, l3, n3, n2);
    free(l2); free(l3);

    CacheList *u1 = calloc((size_t)n_progs * n_masks, sizeof(CacheList));
    CacheList *u2 = calloc((size_t)n_progs * n_masks, sizeof(CacheList));
    for (uint32_t pid = 0; pid < n_progs; pid++) {
        if (progs[pid].arity == 2) {
            for (uint32_t cm2 = 0; cm2 < n_masks; cm2++) {
                dedup_cache_list_arr(&progs[pid], 1, base_states, n_base, cm2, &u1[pid * n_masks + cm2]);
                dedup_cache_list_arr(&progs[pid], 2, base_states, n_base, cm2, &u2[pid * n_masks + cm2]);
            }
        }
    }

    EquivTask *tasks = calloc((size_t)n_threads, sizeof(EquivTask));
    pthread_t *th = malloc((size_t)n_threads * sizeof(pthread_t));
    for (int t = 0; t < n_threads; t++) {
        tasks[t].tid = t; tasks[t].n_threads = n_threads; tasks[t].n_queries = nq;
        tasks[t].q_cl = q_cl; tasks[t].qi = &qi; tasks[t].u1 = u1; tasks[t].u2 = u2;
        pthread_create(&th[t], NULL, equiv_worker, &tasks[t]);
    }
    uint64_t tot_edges = 0;
    for (int t = 0; t < n_threads; t++) { pthread_join(th[t], NULL); tot_edges += tasks[t].ev.len; }
    free(th);

    FILE *fo = fopen(out_path, "wb");
    fwrite(&nq, 4, 1, fo);
    fwrite(&tot_edges, 8, 1, fo);
    for (int t = 0; t < n_threads; t++) {
        if (tasks[t].ev.len) fwrite(tasks[t].ev.buf, sizeof(Edge), tasks[t].ev.len, fo);
        free(tasks[t].ev.buf);
    }
    fclose(fo);
    fprintf(stderr, "Equiv3 nq=%u (%u s2, %u s3) -> %llu directed edges in %.2fs\n",
            nq, n2, n3, (unsigned long long)tot_edges, now_sec() - t0);
    free(tasks); free(q_cl); free_index(&qi);
    for (uint32_t i = 0; i < n_progs * n_masks; i++) { free(u1[i].arr); free(u2[i].arr); }
    free(u1); free(u2);
}

int main(int argc, char **argv) {
    if (argc < 3) {
        fprintf(stderr, "Usage: %s closure_data.bin <verify|unary_fix|depth1|enum3|sieve3|equiv3> ...\n", argv[0]);
        return 1;
    }
    load_data(argv[1]);
    if (strcmp(argv[2], "verify") == 0) {
        run_verify();
    } else {
        for (uint32_t i = 0; i < n_progs; i++) compile_program(&progs[i]);
        if (strcmp(argv[2], "unary_fix") == 0) {
            run_unary_fix(argv[3], argv[4], atoi(argv[5]));
        } else if (strcmp(argv[2], "depth1") == 0) {
            run_depth1(argv[3], atoi(argv[4]));
        } else if (strcmp(argv[2], "enum3") == 0) {
            run_enum3(argv[3], argv[4], atoi(argv[5]));
        } else if (strcmp(argv[2], "sieve3") == 0) {
            run_sieve3(argv[3], argv[4], argv[5], argv[6], atoi(argv[7]), atoi(argv[8]));
        } else if (strcmp(argv[2], "equiv3") == 0) {
            run_equiv3(argv[3], argv[4], atoi(argv[5]));
        } else {
            fprintf(stderr, "Unknown mode: %s\n", argv[2]);
            return 1;
        }
    }
    return 0;
}
