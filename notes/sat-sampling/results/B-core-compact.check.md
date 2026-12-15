# Referee check of B-core-compact.md

Definitions checked against `content/properties/*.md`. All cited theorems exist under `content/theorems/`
with `status: lean` and say what is claimed. These are: `quasi-sober-t0-implies-sober`,
`sober-core-compact-implies-locally-compact`, `sober-implies-well-filtered`,
`locally-compact-well-filtered-implies-baire`, the `closed-extension-*` transfers, `has-generic-point-implies-*`,
`contractible-implies-*`, `product-locally-compact` (no Hausdorff hypothesis, `axioms: []`),
`product-second-category-factors`, `product-f-space-factors`, `zero-set-f-space-implies-f-space`,
`basically-disconnected-implies-zero-set-f-space`, `k2-hausdorff-implies-unique-sequential-limits`,
`first-countable-unique-sequential-limits-implies-t2`, `t2-implies-sober`,
`weakly-locally-compact-t2-implies-k2-space`, `kc-space-implies-weak-hausdorff`,
`k2-space-weak-hausdorff-implies-cgwh`, `weakly-locally-compact-r1-implies-strongly-choquet` and
`regular-weakly-locally-compact-implies-baire`.

## T1 (claims 0–4): confirmed

The Kolmogorov-quotient reduction is sound, step by step. Every open set and every closed set of $X$ is
$q$-saturated, so $q^{-1}$ gives a lattice isomorphism of the open sets, and irreducible closed sets and point
closures correspond. Compactness of $C$ is equivalent to compactness of $q^{-1}C$. The quotient map $q$ is open
and surjective, so local compactness passes both ways. Baire and $\ll$ are lattice notions. From there:

- (a) uses `quasi-sober-t0-implies-sober` and `sober-core-compact-implies-locally-compact`.
- (b) uses `sober-implies-well-filtered` and `locally-compact-well-filtered-implies-baire`.
- A compact open basis gives local compactness, since a compact open $K$ with $x\in K\subseteq U$ is a compact
  neighbourhood.
- Locally compact implies weakly locally compact (recorded).

I tried small non-T₀ quasi-sober spaces (indiscrete spaces, Kolmogorov duplicates of finite posets). They are
all consistent with the claims.

No recorded theorem has hypotheses quasi-sober + core-compact, so the claim "none recorded" is true.

- **0** quasi-sober + core-compact + ¬locally compact: confirmed.
- **1** the same with ¬weakly locally compact: confirmed.
- **2** quasi-sober + locally compact + ¬Baire: confirmed.
- **3** quasi-sober + core-compact + ¬Baire: confirmed.
- **4** quasi-sober + compact-open-basis + ¬Baire: confirmed.

## S1 (claim 5): closed extension of the coded cylinder space, confirmed

Recorded values of $Y$: core-compact (Lean), not weakly locally compact
(`CodedCylinderSpace.not_weaklyLocallyCompactSpace`), T₁, countable and second countable (Lean instances), and
nontrivial (a Lean condition). The JSON values then follow:

- **Core-compact**, by `closed-extension-core-compact`.
- **Not weakly locally compact**, by `closed-extension-weakly-locally-compact`. The direct argument is also
  right: a cover $O_i$ of $K\cap Y$ gives the cover $O_i\cup\{p\}$ of $K$.
- **Not locally compact**, since locally compact implies weakly locally compact.
- **Has a generic point**, so it is contractible, simply connected, has a unique path class, and is acyclic.
  Acyclic gives finitely generated total homology. Has a generic point also gives hyperconnected.
- **Countable** and **second countable**, by the closed-extension transfers.
- **T₀**, since $Y$ is T₁ and `closed-extension-t0` applies.
- **Not T₁** (`closed-extension-not-t1`, since $Y$ is nonempty).
- **Not normal** (`closed-extension-not-normal`, since $Y$ is T₁ with at least two points).
- **Not compact**: $Y^+$ compact would make $Y$ compact (`closed-extension-compact`), hence weakly locally
  compact, which it is not.

The homotopy formula is also correct: the complement of $H^{-1}W$ is $(Y^+\setminus W)\times\{0\}$, which is
closed.

## S2 (claim 6): Hofmann–Lawson space, confirmed

**Not weakly locally compact.** I read `HofmannLawsonSpace.not_locallyCompactSpace`
(`lean/TopologyByExample/Spaces/DomainTheoryFrontierSpaces.lean`, around line 502). It calls
`local_compact_nhds p₀ univ`, so it uses only a compact neighbourhood $K$ of $p_0$. The neighbourhood serves
only to show that the fibres of $K$ over a rational interval $[c,d]\subseteq[0,1]$ are nonempty. The
contradiction comes from the diagonal parameter $(c,d,F)$ with $F_q=\pi(K\cap\{y\ge q\})$, and that parameter
is reached for every compact $K$ by `hlParam_surjective`.

So the stronger lemma holds: no compact set meets every fibre over a nondegenerate rational interval in $[0,1]$.
Not weakly locally compact follows, and not locally relatively compact follows by
`locally-relatively-compact-implies-weakly-locally-compact`.

**Not σ-compact.** The sets $\pi(K_n)$ are compact, hence closed, in $[0,1]$. They cover $[0,1]$, since every
fibre is nonempty (`exists_matching_lowerOpenUnit`). Baire category in $[0,1]$ then gives an interior
containing a rational interval $[c,d]$, which contradicts the lemma. Correct.

**Menger.** `preimage_val_subset_iff` shows that $U\mapsto U\cap X$ reflects inclusion. Since $X$ carries the
induced topology, this map is a frame isomorphism $\mathcal O(P)\cong\mathcal O(X)$. The definition page states
Menger in terms of covers and finite selections, so it transfers along the isomorphism.

The product $P$ is σ-compact. A set $(0,b]$ in the lower-ray topology is compact: the member of a cover
containing $b$ is some $(0,a)$ with $a>b$, and it covers $(0,b]$. Hence $[0,1]\times(0,b]$ is compact and $P$
is the union of countably many such sets. A σ-compact space is Menger: in round $n$, cover $K_n$ by finitely
many members.

**Other values.** Each of these is recorded with a Lean proof:

- core-compact;
- second countable, hence Lindelöf;
- T₀;
- not Baire (`not_baireSpace`);
- not normal;
- not compact;
- not locally compact.

**Note for integration.** The space records currently give weakly locally compact, locally relatively compact
and σ-compact as `unknown`, attached to the open problem `dcpo-and-core-compact-main-questions`. This claim
settles all three cells (all false), so the problem's cell list needs updating.

## S3 (claim 7): ℕ_cof × ℝ, confirmed

- **Locally compact.** In the cofinite naturals every subset is compact, so every open neighbourhood is a
  compact neighbourhood. The real line is locally compact, and `product-locally-compact` has no separation
  hypothesis.
- **Not of second category.** The cofinite naturals are a countable union of closed singletons with empty
  interior, so they are meagre. The product is then meagre by `product-second-category-factors`. Being nonempty,
  it is not Baire, by `baire-nonempty-implies-second-category`.
- **Not an F-space.** The direct argument suffices: $f(n,t)=t$ gives the cozero sets $\mathbb N\times(0,\infty)$
  and $\mathbb N\times(-\infty,0)$. A basic neighbourhood $U\times(-\varepsilon,\varepsilon)$ of $(n,0)$ meets
  both. So it is also not an F-space in the zero-set sense and not basically disconnected, by the
  contrapositives of the two recorded implications.
- **T₁, not T₂.** A product of T₁ spaces is T₁. The factor $\mathbb N_{\rm cof}$ embeds, it is not Hausdorff,
  and Hausdorffness is hereditary, so the product is not T₂.
- **Connected.** Both factors are connected.
- **Second countable.** The cofinite naturals have only countably many open sets.
- **σ-compact.** The product is the union of the compact sets $\mathbb N\times[-n,n]$.

## Open claims: partial results

- **8** core-compact + ¬weakly locally compact + normal, "impossible for T₁ or regular spaces": **proved.**
  - A regular core-compact space is locally compact. The cover trick is correct, because $\overline W\subseteq V$
    and $U\setminus\overline W$ misses $\overline W$.
  - A T₁ normal space is regular.
  - The prose's side claims also check out against the definition pages. A T₁ pseudonormal space is regular
    (points are countable closed sets). Collectionwise normal implies normal (two disjoint closed sets form a
    discrete family). Completely normal implies normal. Shrinking implies normal (the argument given is right).
    Fully T₄ implies normal: if $z$ is in both stars, $\operatorname{St}(z,\mathcal V)$ meets both $A$ and $B$.
    None of these needs T₁.
  - The ultraconnected strategy is only a suggestion, not a theorem. Its premise, that ultraconnected implies
    normal, is correct.
- **9** core-compact + ¬weakly locally compact + hereditarily paracompact, "impossible for hyperconnected T₁
  spaces": **proved**, and T₁ is not needed.
  - In a nonempty hyperconnected space, a locally finite family of nonempty open sets is finite.
  - Hence a paracompact hyperconnected space is compact.
  - Open subspaces are again hyperconnected, so a hereditarily paracompact hyperconnected space has every open
    set compact. It is therefore Noetherian, so every subset is compact, and it is locally compact.
  - So the partial statement holds for all hyperconnected spaces.
- **10** core-compact + k₂-Hausdorff + ¬CGWH, the first-countable case: **proved.** The chain is k₂-Hausdorff,
  then unique sequential limits, then (first countable) T₂, then sober. With core-compactness that gives locally
  compact. Locally compact T₂ gives a k₂-space, T₂ gives KC and hence weak Hausdorff, and together these give
  CGWH. Every step is a recorded theorem.
- **11** locally compact + k₂-Hausdorff + ¬CGWH: the first-countable case is **proved** by the same chain.
  - "Locally compact KC implies T₂" is **proved**. KC implies T₁, so $X\setminus\{y\}$ is a neighbourhood of
    $x$. Take a compact neighbourhood $K$ inside it; $K$ is closed, so $\operatorname{int}K$ and $X\setminus K$
    separate $x$ and $y$.
  - "k₂-Hausdorff need not be KC" is supported by recorded spaces: `reals-cocountable-point` and
    `opc-arens-fort` have k₂-Hausdorff true and KC false, both in Lean.
- **12** locally compact + k₂-Hausdorff + ¬strongly Choquet, the first-countable case: **proved.** Locally compact
  T₂ is R₁, so `weakly-locally-compact-r1-implies-strongly-choquet` applies.
- **13** locally compact + semiregular + ¬Baire: "locally compact regular spaces are Baire" is **proved** by the
  recorded `regular-weakly-locally-compact-implies-baire`.
- **14** locally compact + unique sequential limits + ¬Baire, the first-countable case: **proved.** First
  countable with unique sequential limits gives T₂, and locally compact T₂ is regular, hence Baire.
  - The remark about the doubled-top $\omega_1+1$ is consistent. A countable sequence converging to a top is
    eventually that top, so limits are unique, and the dense isolated points make it Baire. That remark is not
    part of any claim.

```json
[
 {"index": 0, "verdict": "confirmed", "note": "Kolmogorov reduction sound; recorded quasi-sober+T0=>sober and sober+core-compact=>locally compact."},
 {"index": 1, "verdict": "confirmed", "note": "From claim 0 and locally compact => weakly locally compact."},
 {"index": 2, "verdict": "confirmed", "note": "Kolmogorov reduction; sober=>well-filtered; locally compact + well-filtered=>Baire (all recorded)."},
 {"index": 3, "verdict": "confirmed", "note": "Claims 0 and 2."},
 {"index": 4, "verdict": "confirmed", "note": "A compact open basis gives local compactness; then claim 2."},
 {"index": 5, "verdict": "confirmed", "note": "All 16 values follow from recorded coded-cylinder values (core-compact, not WLC, T1, countable, second countable, nontrivial) and recorded closed-extension transfers; not compact because compact implies WLC."},
 {"index": 6, "verdict": "confirmed", "note": "The Lean proof of not locally compact only uses a compact neighbourhood, so it proves not WLC (hence not LRC); not sigma-compact by Baire category on the projections; Menger via the frame isomorphism with the sigma-compact [0,1]x(0,1)_lower. Settles three unknown cells of open problem dcpo-and-core-compact-main-questions (WLC, LRC, sigma-compact all false)."},
 {"index": 7, "verdict": "confirmed", "note": "All values checked directly; product-locally-compact needs no separation; the cozero sets Nx(0,inf), Nx(-inf,0) witness not an F-space."},
 {"index": 8, "verdict": "confirmed", "note": "Open; the partial result (impossible when T1 or regular) is proved: regular core-compact => locally compact, and T1 normal => regular."},
 {"index": 9, "verdict": "confirmed", "note": "Open; the partial result is proved and holds for all hyperconnected spaces (T1 not needed): hereditarily paracompact hyperconnected => Noetherian => locally compact."},
 {"index": 10, "verdict": "confirmed", "note": "Open; the first-countable case is proved by a chain of recorded theorems (k2H=>US, 1st ctbl+US=>T2=>sober=>LC, LC T2=>CGWH)."},
 {"index": 11, "verdict": "confirmed", "note": "Open; first-countable case proved; locally compact KC => T2 proved; k2H not KC witnessed by reals-cocountable-point and opc-arens-fort."},
 {"index": 12, "verdict": "confirmed", "note": "Open; first-countable case proved (LC T2 is R1, so the recorded WLC+R1=>strongly Choquet applies)."},
 {"index": 13, "verdict": "confirmed", "note": "Open; the regular case is the recorded regular-weakly-locally-compact-implies-baire."},
 {"index": 14, "verdict": "confirmed", "note": "Open; the first-countable case is proved (US + 1st countable => T2; LC T2 => regular => Baire)."}
]
```


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
