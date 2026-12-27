/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.ArmLoop.Sides

/-! # The sides of the arm and a loop around the critical value, [Jas26b, Section 11]

Everything is at the center `c = c_H` of a satellite component in a chain. `X = ℂ \ W`, `F = fⁿ`, `L = Lp p = log (10 p)`, `B = Bp p = exp √L`.
`e(t) = exp (2πit)` is `ex t`; the point of height `s = 2^{-d}` and external angle `ϑ` is `ψ (exp (s + 2πiϑ))`. A constant `C` bounds the constants
of the earlier sections; all constants of this file are chosen from `C` alone, before `p`, the component, `k`, `n`, `l`, `h`.

| paper | here |
|---|---|
| Lemma 11.1 | `Rays.lemma_11_1` |
| Lemma 11.2(a), (b) | `Rays.lemma_11_2a`, `Rays.lemma_11_2b` |
| Proposition 11.3 | `Rays.prop_11_3` |
| Lemma 11.4 | `Rays.lemma_11_4`, with `Rays.Cons.least`, `Rays.S₁_least`, `Rays.exists_S₁` (that `P₀` is a Jordan domain is assumed, `Rays.IsCap`) |
| Lemma 11.5 | `Rays.exists_Pl` (parametrization, `F^l` is `z ↦ z^{2^l}`), `Rays.IsPl.boundary` (the curve `Γ_l`) |
| (11.2) | `Rays.gamma_near` |
| short paths do not wind | `no_winding`; the count of preimages: `Dyn.net` |
| the disks `Δ_i` | `Dyn.sep` |
| Proposition 11.6 | `Rays.prop_11_6` |

Hypotheses. ACCEPTED: `Cusp.Uniformization`, `JordanIndex` (Jordan curve theorem with winding numbers); fields of `Dyn`, `Rays` and `Rays.Portrait` marked so
(Riemann maps and their extension, Böttcher coordinates, local connectivity of the Julia set, plane topology of the rays); `Rays.IsCap` (Jordan, Riemann,
Carathéodory). NEW: `OuterBoundary` (the outer boundary of a finite union of balls, p. 57, plane topology without dynamics); `Center.Data` (Section 6);
`Dyn.inj_arm` (Lemma 6.9(d)), `Dyn.disk` (Lemma 6.1(a)); `Rays.Input` (Proposition 10.7, Proposition 9.5(a), Lemma 9.3(a)); fields `vertex_only`, `two`,
`arm_sec`, `β_f`, `fix` of `Rays.Portrait` (Lemma 5.2(a), (b)). Everything else in Section 11 is proved.

That the structures `Dyn`, `Rays`, `Rays.Portrait` describe the center is not proved here.

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/
