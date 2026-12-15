# Referee check: A-cech-hemicompact.md

I checked each proof against the definitions in `content/properties/` (hemicompact, weakly-locally-compact,
w-space, k-omega-1/3-space, strongly-kc, cech-complete, tychonoff-space (completely regular + T2), proximal,
well-based, zero-dimensional, scattered, countable-tightness, sequential, pseudocompact, countably-compact,
limit-point-compact, lindelof, normal, paracompact, core-compact, pseudometrizable). Results the file calls
"recorded" exist as theorem pages: proximal-implies-{w-space, completely-regular},
w-space-implies-frechet-urysohn, k-omega-1-space-t1-implies-hemicompact, k-omega-3-space-implies-k-omega-1-space,
cech-complete-implies-tychonoff-space, pseudometrizable-implies-proximal, hemicompact-implies-sigma-compact,
first-countable-implies-w-space, weakly-locally-compact-sigma-compact-implies-hemicompact. One exception:
"k_{ω,3} ⇒ T1" has no theorem page. It is immediate anyway: {x} ∩ K_n is empty or a point of the Hausdorff
space K_n, so it is closed in K_n, and by the k_ω condition {x} is closed.

## Claim 0: Čech complete + hemicompact ⇒ weakly locally compact. **Confirmed.**

Lemma A(a): suppose no K_n is a neighbourhood of x. Then the open set W_n ∋ x is not contained in K_n. So
S = C ∪ {y_n} is compact (the cover argument is correct and uses no separation), and S lies in no K_m
because y_m ∉ K_m. This needs the K_n to be increasing, which the file arranges. Lemma B: the V_n are open in
bX and C = ∩ cl V_n = ∩ V_n ⊆ ∩ G_n = X. The sets cl V_n \ O are compact, decreasing and have empty
intersection, so one of them is empty. An open U ⊇ C of X has the form O ∩ X with O ⊇ C. Correct. The
consequences (Tychonoff + WLC ⇒ LC, LRC, core-compact, σ-LC) are correct.

## Claim 1: hemicompact W-space ⇒ weakly locally compact. **Confirmed.**

The first player's moves are neighbourhoods U_n of x, and U_n ⊄ K_n, otherwise K_n would be a neighbourhood
of x. The second player's replies y_n ∉ K_n converge to x, so {x} ∪ {y_n} is compact in any space, and it lies
in no K_m. I found no T0 or other separation issue.

## Claim 2: regular k_{ω,1} ⇒ hemicompact. **Confirmed.**

In any space the Kolmogorov quotient q is open and every open set is saturated, so preimages of compact sets
are compact. Regularity is used only to make X_0 T1 (regular ⇒ R0, and R0 + T0 ⇒ T1). The transfer of the
k_{ω,1} condition is correct: q^{-1}(A) ∩ K_n = (q|K_n)^{-1}(A ∩ q(K_n)), and closed sets of X are saturated.
Cofinality also holds: q(K) ⊆ L_m gives K ⊆ q^{-1}(L_m).

## Claim 3: k_{ω,3} ⇒ Hausdorff (indeed normal). **Confirmed.**

Each K_n is closed in X. In the induction the two closed sets of K_{n+1} are disjoint, using the four
disjointness conditions. K_n \ A_n is closed in K_{n+1}. A_{n+1} ∩ K_n = A_n. cl A_{n+1} ∩ G = ∅ follows from
cl P ∩ cl Q = ∅ and G ∩ K_{n+1} ⊆ Q. A ∩ K_m = A_m is open in K_m, so A is open. Normal + T1 ⇒ T2. The T1
step is not a recorded page (see above) but is trivial. The cited survey is marked as not checked, which is
correct per the citation policy.

## Claim 4: Hausdorff sequential ⇒ strongly KC. **Confirmed.**

Countably compact (the countable-cover definition) is equivalent to every sequence having a cluster point,
as the property page shows. In a Hausdorff space a convergent sequence has its limit as its only cluster
point, so a countably compact subspace is sequentially closed, and therefore closed.

## Claim 5: proximal T0 ⇒ strongly KC. **Confirmed.**

Proximal ⇒ completely regular, and completely regular + T0 ⇒ functionally Hausdorff ⇒ T2. Proximal ⇒ W ⇒
Fréchet–Urysohn ⇒ sequential. Then claim 4 applies. All steps are recorded.

## Claim 6: space V (countable wedge of [0,ω_1] at ω_1). **Confirmed.** I checked every JSON value.

- Base at p: an open set containing p contains (α_n, ω_1] in copy n, and sup α_n < ω_1. Each U_α is clopen. So
  **well-based** holds (at ordinal points < ω_1 there are countable decreasing interval bases). It is **not
  first-countable**: given countably many α_k, take α = sup α_k + 1.
- **t2, regular, zero-dimensional**: the argument is correct. Intervals (β,γ]_n with γ < ω_1 are clopen in V.
- **hemicompact, k-omega-3, k-omega-1**: an infinite set with at most one point in each copy and not
  containing p has closed traces, so it is closed and discrete. Hence every compact set lies in some K_N. A
  set with closed traces on every copy is closed in the quotient whether or not it contains p.
- **not WLC, LC, LRC, σ-LC, core-compact**: a compact neighbourhood of p contains some U_α, which meets every
  copy. Core-compact fails because Hausdorff ⇒ sober, and sober + core-compact ⇒ LC.
- **not strongly-kc**: [0,ω_1)_0 is countably compact, and p lies in its closure.
- **not compact, countably compact or limit point compact**: {0_n} is infinite, closed and discrete.
  **Not pseudocompact**: the function f given is continuous. The 0_n are isolated, the set {0_n : n ∉ O} is
  closed, and f = 0 near p.
- **lindelof**: the member containing p contains some U_α, and the complement of U_α is a countable union of
  compact sets. Hence **paracompact** (regular Lindelöf) and **normal**.
- **scattered**: every point other than p lies in an open copy of ω_1, and {p} is isolated in itself.
- **not separable**: a countable set is bounded in copy 0.
- **not sequential**: no sequence off p converges to p, because a countable set is bounded, yet p ∈ cl(V \ {p}).
  Hence **not Fréchet–Urysohn** and **not W**. **Not countable-tightness** for the same reason.
- **not cech-complete** (claim 0) and **not proximal** (proximal ⇒ W).

## Claim 7: ℚ × two-point indiscrete space. **Confirmed** (all JSON values). There is a prose error outside the JSON.

- Its open sets are exactly U × I_2. The pseudometric |q − r| gives exactly these open sets. So
  **pseudometrizable**, hence **proximal**, **first** and **second countable**, **W**, **regular**,
  **normal**, **Lindelöf** and **separable**.
- **not t0**. Singletons are compact (and countably compact) and not closed, so **not kc**, **not strongly
  kc**.
- **not core-compact**: the page's definition of ≪ is lattice-theoretic, the open-set lattice is that of ℚ,
  and ℚ is sober and not LC. Hence **not LC**.
- **not WLC**: the projection to ℚ is open, continuous and preserves compact sets. Hence **not LRC**.
- **not hemicompact**: it is first countable and not WLC (claim 1).
- **not cech-complete**: Tychonoff requires T2.
- **Prose error (not in the JSON):** line 7 says the space is "not σ-compact". This is false. ℚ × I_2 is the
  countable union of the compact sets {q} × I_2, so it is σ-compact. Delete that phrase before reuse. Line 5b's
  aside about "[0,ω_1] ⊔ sequential fan" is not claimed in the JSON and I did not check it.

```json
[
  {"index": 0, "verdict": "confirmed", "note": "Lemma A(a) + Lemma B correct; consequences via Tychonoff correct."},
  {"index": 1, "verdict": "confirmed", "note": "Lemma A(b) correct with no separation axiom; needs increasing K_n, which is arranged."},
  {"index": 2, "verdict": "confirmed", "note": "Kolmogorov quotient argument correct; regularity only used for X_0 T1."},
  {"index": 3, "verdict": "confirmed", "note": "Inductive normality construction checked; T1 step (no recorded page) is trivial: traces of a point on Hausdorff K_n are closed."},
  {"index": 4, "verdict": "confirmed", "note": "Countably compact subspace is sequentially closed in a Hausdorff space."},
  {"index": 5, "verdict": "confirmed", "note": "Proximal => completely regular (T0 gives T2) and W => Frechet-Urysohn; then index 4."},
  {"index": 6, "verdict": "confirmed", "note": "All 29 asserted values of the wedge V verified."},
  {"index": 7, "verdict": "confirmed", "note": "All JSON values verified; prose wrongly says 'not sigma-compact' (it is sigma-compact: union of {q} x I_2); not in JSON, delete from prose."}
]
```


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
