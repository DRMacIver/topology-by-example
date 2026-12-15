# Referee check of D-generalized-metric.md

Checked against the definitions in `content/properties/` (semimetrizable, symmetrizable, monotonically-normal,
w-space, embeds-in-w-group, proximal, well-based, σ-space, $k$-network, paracompact (no $T_2$), etc.) and the
recorded theorems and space values. I read the space values from `topology_by_example.remaining <space> --format json`.

Recorded facts the file relies on, confirmed:
- theorems: `semimetrizable-implies-symmetrizable`, `semimetrizable-implies-first-countable`,
  `proximal-implies-w-space`, `w-space-implies-frechet-urysohn`, `embeds-in-w-group-implies-w-space`,
  `w-space-locally-countable-implies-first-countable`, `corson-compact-implies-embeds-in-w-group`,
  `product-corson-compact`, `proximal-separable-implies-second-countable`,
  `monotonically-normal-implies-hereditarily-collectionwise-normal`, `submetrizable-implies-gdelta-diagonal`,
  `gdelta-diagonal-implies-gdelta-points`, `strongly-choquet-implies-baire`,
  `sneider-compact-t2-gdelta-diagonal-metrizable`, `first-countable-t0-admits-group-implies-metrizable`;
- butterfly values: regular, $T_2$, separable, first countable, not second countable, not metrizable or
  pseudometrizable, not developable or Moore, no σ-locally finite base, not locally metrizable, not proximal,
  perfectly normal, hereditarily paracompact, HCWN, σ-space, $G_\delta$ space, Baire, cardinality $\mathfrak c$.
  Monotonically normal, semimetrizable and $k$-network are unknown in the data, as the file says;
- Sorgenfrey line values: semimetrizable false (asserted), pseudometrizable false, separable, $T_2$, first
  countable. Monotonically normal and symmetrizable are unknown;
- Michael line values: normal true, perfectly normal false, $T_2$, first countable, weakly first countable true.
  **Semimetrizable is unknown, not "recorded false"** as §4 of the file says (see claim 10).

## Per-claim verdicts

**0. semimetrizable + normal ⇒ perfectly normal. Confirmed.**
- $C\subseteq O_n(C)$ because $B(c,1/n)\subseteq\{x:d(x,C)<1/n\}$ (by symmetry) and the ball is a neighbourhood.
- $d(x,C)=0$ implies $x\in\overline C$, since the balls form a neighbourhood base.
- So every closed set is $G_\delta$.
- The page's definition of perfectly normal (normal + closed sets $G_\delta$) needs nothing more. Semimetrizable gives $T_1$ through $d(x,y)=0\iff x=y$.

**1. semimetrizable + CWN ⇒ paracompact. Confirmed with repair.**
- The σ-discrete closed refinement argument is correct. One implicit point: the neighbourhood $U_\alpha\setminus V_n$ is taken at the *least* $\alpha$ with $x\in U_\alpha$. It misses $F_{n,\gamma}$ for $\gamma>\alpha$ because $U_\alpha\subseteq\bigcup_{\beta<\gamma}U_\beta$.
- The CWN expansion step is correct. CWN implies normal, since two disjoint closed sets form a discrete family. The family $V_\alpha\cap W$ is discrete: a point outside $\overline W$ has $X\setminus\overline W$, and a point inside lies in a single $V_\beta$.
- The file's "subparacompact" is the textbook notion (σ-discrete closed refinement). `content/properties/subparacompact.md` defines something different, but the proof uses only what it constructs.
- **Literature step:** Michael's theorem (regular + σ-locally finite open refinements ⇒ paracompact). It is not recorded. Repair, a standard proof:
  - (a) From a σ-locally finite open refinement $\bigcup_n\mathcal G_n$ with $W_n=\bigcup\mathcal G_n$, the sets $G\setminus\bigcup_{k<n}W_k$ ($G\in\mathcal G_n$) form a locally finite refinement covering $X$. Use $W_m$ as a neighbourhood for $x\in W_m$.
  - (b) By regularity, apply (a) to a cover by open sets whose closures lie in members. Taking closures gives a locally finite closed refinement.
  - (c) Let $\mathcal A$ be a locally finite refinement. Take a locally finite closed refinement $\mathcal F$ of a cover by open sets each meeting finitely many members of $\mathcal A$. Put $A'=X\setminus\bigcup\{F\in\mathcal F:F\cap A=\varnothing\}$. This set is open and contains $A$. The family $\{A'\cap U_A\}$ is a locally finite open refinement, because $F$ meets $A'$ iff it meets $A$.
  - Here the space is normal and $T_1$, hence regular.

**2. semimetrizable + HCWN ⇒ hereditarily paracompact. Confirmed with repair.** Semimetrizability passes to subspaces (restrict $d$; traces of balls give a base), so claim 1 applies to each subspace. Same Michael repair.

**3. MN + semimetrizable ⇒ σ-space. Wrong/unproved.**
- The Heath–Lutzer–Zenor step is correct as sketched. Take $\mu$ monotone in $U$; this can be arranged with $\mu'(x,U)=\bigcup_{x\in V\subseteq U}\mu(x,V)$. Then $S_n(U)=\bigcup_{y\in U_n}\mu(y,U)$ is open, satisfies $\overline{S_n(U)}\subseteq U$ (with $\mu(p,X\setminus U_n)$ as witness), and is monotone, with $\bigcup_n S_n(U)=U$. So the space is stratifiable.
- The step "stratifiable ⇒ σ-space" (Heath) is cited only.
- I could reduce it to a $g$-function characterisation of stratifiability: $y_n\in g(n,x)$ and $x_n\in g(n,y_n)$ ⇒ $x$ is a cluster point of $(x_n)$.
- Given that, the network argument works. Use locally finite closed refinements of $\{g(n,y)\}$ (available by claim 1, since the space is paracompact and regular), and pass to a subsequence $y_{n_k}\in g(k,x)$.
- I could not derive that characterisation from $\mu$ and $d$. The result is true in the literature, but the file does not prove it.

**4. $T_2$ + symmetrizable + Fréchet–Urysohn ⇒ semimetrizable. Confirmed.**
- Extracting distinct terms is legitimate: in a Hausdorff space no value $\ne x$ can recur infinitely often in a sequence converging to $x$.
- The proof that $A$ is closed via the ball test is correct.
- Balls contain an open neighbourhood base, because open sets pass the ball test.

**5. embeds in $W$-group + separable ⇒ pseudometrizable. Confirmed with repair.**
- The lemma is the recorded `w-space-locally-countable-implies-first-countable`.
- The closure step is right: $U_n\cap\overline H\subseteq\overline{U_n\cap H}$ for open $U_n$. Topological groups have closed-neighbourhood bases at $e$, since $\overline W\subseteq WW^{-1}$.
- $X\subseteq\overline D\subseteq\overline H$.
- **Literature step:** Birkhoff–Kakutani without $T_0$. Only the $T_0$ version is recorded (`first-countable-t0-admits-group-implies-metrizable`). Repair:
  - $N=\overline{\{e\}}$ is a normal subgroup, and $G\to G/N$ is open.
  - Groups are $R_0$ ($x\in\overline{\{y\}}\iff y\in\overline{\{x\}}$), so every open set is $N$-saturated.
  - $G/N$ is a $T_0$ first countable group, hence metrizable by the recorded theorem. Pulling the metric back gives a compatible pseudometric on $G$. (The recorded proof itself also goes through "countably generated uniformity ⇒ pseudometrizable".)

**6. countable $W$-space ⇒ first countable. Confirmed.** Correct, and already recorded: countable implies locally countable, then `w-space-locally-countable-implies-first-countable`.

**7. well-based + $G_\delta$ points ⇒ first countable. Confirmed.** Cases on the length $\lambda$ of the base:
- successor $\lambda$: there is a least element;
- cofinality $\omega$: a countable cofinal subsequence is a base;
- uncountable cofinality: the countably many $U_{\alpha_n}$ lying inside the $G_\delta$ witnesses have a bound $\alpha<\lambda$, so $U_\alpha=\{x\}$ and $x$ is isolated.

**8. butterfly-space, all listed values. Confirmed.**
- Semimetrizable: the neighbourhood system is symmetric in all three cases, and the axis part of $B_n(q)$ is empty once $n^2>1/e$. The butterfly is $T_2$.
- Monotonically normal: I re-derived all three cases. In the mixed case $|c-x|<\tfrac54\delta<\varepsilon$ and $e<2\delta\tau\le\varepsilon|c-x|$, using $\delta\le1/4$.
- No σ-locally finite $k$-network:
  - Closures may be taken (regular).
  - In Step 1, the pigeonhole is over indices, which is fine even if the $x_k$ repeat or equal $x$.
  - In Step 2, $(y,t)\notin B_1(y)$ because $W_1(y)$ needs $t<0$.
- Symmetrizable: by `semimetrizable-implies-symmetrizable`.
- Not in a $W$-group: by claim 5 (separable, recorded not pseudometrizable).
- Proximal false: recorded.
- All other listed values match the recorded values.

**9. sorgenfrey-line. Confirmed.**
- The MN operator is correct.
- It is $T_2$, first countable (hence FU) and recorded not semimetrizable, so claim 4 makes it not symmetrizable.
- Separable and recorded not pseudometrizable, so claim 5 means it does not embed.
- Other values are recorded.

**10. michael-line. Confirmed with repair.**
- The MN operator is correct, checking the pairs rational/rational, rational/irrational and irrational/irrational.
- But "not semimetrizable (recorded)" is false: the value is unknown in the data. Repair: the Michael line is normal and not perfectly normal (both recorded), so it is not semimetrizable by claim 0. It is $T_2$ and first countable, so claim 4 makes it not symmetrizable.

**11. $Y=(\omega\times\omega_1)\cup\{\infty\}$. Confirmed.** Checked:
- the subspace description (the traces of product neighbourhoods are exactly the $N_{F,G}$);
- the MN operator for one non-isolated point;
- the uniformity axioms and the induced topology. In the proximal strategy, a point outside $N_{F_n,G_n}$ is frozen: its first coordinate enters $F_{n+1}$. Otherwise the non-$\infty$ terms have first coordinate $>n$ and distinct second coordinates, so they converge to $\infty$;
- not first countable;
- the continuous injection into $\mathbb R^2$, hence $G_\delta$-diagonal and $G_\delta$ points;
- not semimetrizable, not symmetrizable (claim 4), not well-based (claim 7);
- not core-compact: the cover $\{Y\setminus S\}\cup\{\{s\}:s\in S\}$ has no finite subfamily covering $V$. Hence not locally compact;
- hereditarily paracompact;
- not separable;
- Tychonoff and $T_2$.

Embedding in a $W$-group has a small gap: the file does not say why $A(\omega_1)$ is Corson. Filled: $\alpha\mapsto e_\alpha$, $\infty\mapsto0$ is a continuous injection of a compact space into $\Sigma(\mathbb R^{\omega_1})$. Then `product-corson-compact` and `corson-compact-implies-embeds-in-w-group` apply, and a subspace of an embedded space embeds.

**12. butterfly × ℚ. Confirmed.**
- $\max(d_1,d_2)$ is a semimetric.
- Developability and σ-locally finite $k$-networks pass to (closed) subspaces by traces, and the butterfly is a closed subspace.
- Each $X\times\{q\}$ is closed and nowhere dense, since $\{q\}$ is not open in ℚ. So the product is meagre, not second category and not Baire. It is not strongly Choquet by `strongly-choquet-implies-baire`.
- Cardinality $\mathfrak c$.

**13. butterfly × discrete($2^{\mathfrak c}$). Confirmed.** Semimetrizable and the negative values are as in claim 12. Cardinality $2^{\mathfrak c}\ne\mathfrak c$. Baire, because each slice $X\times\{d\}$ is an open Baire copy of the butterfly.

**14–17 (open). Partial statements checked.**
- 14: "a non-perfect MN symmetrizable example cannot be first countable" is correct. MN gives $T_1$ + normal, hence $T_2$; first countable gives FU; claim 4 gives semimetrizable; claim 0 gives perfectly normal. The Arens-space remark is not checked and does not matter.
- 15: conditional only. Note it would also need Michael's theorem (repair above) and symmetrizable ⇒ $T_1$ (recorded).
- 16: correct.
  - A Hausdorff semimetrizable space has a $G_\delta$-diagonal via $W_n$: if $y,z\in\operatorname{int}B(x_n,1/n)$ for all $n$, then $x_n\to y$ and $x_n\to z$.
  - So compact Hausdorff examples are metrizable (Šneider), and locally compact Hausdorff examples are locally metrizable.
  - The separable case is correct: proximal + separable ⇒ second countable, proximal ⇒ completely regular, semimetrizable ⇒ $T_1$, then Urysohn.
- 17: "separable proximal spaces are metrizable" needs $T_0$; without it read "pseudometrizable". "$\omega_1$ embeds" is not checked; it is only a remark.

```json
[
 {"index": 0, "verdict": "confirmed", "note": "semi-stratification argument correct with the page definitions"},
 {"index": 1, "verdict": "repaired", "note": "Michael's theorem (regular + sigma-locally finite open refinements => paracompact) was cited; standard proof supplied; also make explicit that x's neighbourhood uses the least alpha"},
 {"index": 2, "verdict": "repaired", "note": "as index 1, plus heredity of semimetrizability"},
 {"index": 3, "verdict": "rejected", "note": "HLZ step (MN + semi-stratifiable => stratifiable) verified; 'stratifiable => sigma-space' (Heath) is cited only and I could not supply its proof (needs a g-function characterisation of stratifiability)"},
 {"index": 4, "verdict": "confirmed", "note": "convergence lemma and Frechet step correct"},
 {"index": 5, "verdict": "repaired", "note": "non-T0 Birkhoff-Kakutani cited; repaired via the T0 quotient G/cl{e} and the recorded first-countable-t0-admits-group-implies-metrizable"},
 {"index": 6, "verdict": "confirmed", "note": "already recorded via w-space-locally-countable-implies-first-countable"},
 {"index": 7, "verdict": "confirmed", "note": "cofinality case split correct"},
 {"index": 8, "verdict": "confirmed", "note": "semimetric, MN operator and k-network argument re-derived; other values recorded or follow from claim 5 and semimetrizable-implies-symmetrizable"},
 {"index": 9, "verdict": "confirmed", "note": "MN operator correct; not symmetrizable from claim 4 and recorded non-semimetrizability"},
 {"index": 10, "verdict": "repaired", "note": "Michael line semimetrizable is unknown in the data, not recorded false; repaired: normal + not perfectly normal + claim 0 gives not semimetrizable, then claim 4"},
 {"index": 11, "verdict": "confirmed", "note": "all values checked; filled the small gap that A(omega_1) is Corson compact via alpha -> e_alpha"},
 {"index": 12, "verdict": "confirmed", "note": "meagre via the slices X x {q}; closed-subspace heredity correct"},
 {"index": 13, "verdict": "confirmed", "note": "Baire since the slices are open copies of the Baire butterfly"},
 {"index": 14, "verdict": "confirmed", "note": "open; partial claim (a non-perfect example cannot be first countable) is correct"},
 {"index": 15, "verdict": "confirmed", "note": "open; conditional remark would also need Michael's theorem"},
 {"index": 16, "verdict": "confirmed", "note": "open; compact/locally compact/separable reductions correct"},
 {"index": 17, "verdict": "confirmed", "note": "open; 'separable proximal => metrizable' should say pseudometrizable (no T0)"}
]
```

This check was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
