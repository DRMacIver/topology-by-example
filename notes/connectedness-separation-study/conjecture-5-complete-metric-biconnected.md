# Conjecture 5 Handoff: Completely Metrizable Biconnected Spaces Without a Dispersion Point

**Lean-verified resolution, 4 December 2026:** the unrestricted conjecture is
false under CH. The complete construction and proofs are in
[A CH counterexample to the complete-metric biconnected conjecture](conjecture-5-ch-counterexample.md).
The example is nonseparable, completely metrizable and biconnected, and remains
connected after every finite deletion, so it has no dispersion point. The
construction is formalized in
[`Conj5Complete.lean`](../../lean/TopologyByExample/Spaces/CompleteMetricBiconnected.lean),
with `TopologyByExample.Conj5Complete.exists_counterexample` as its final theorem.
CH is its sole hypothesis; the theorem uses only the standard Lean axioms
`propext`, `Classical.choice`, and `Quot.sound`. The
[formalization record](conjecture-5-formalization.md) describes the checked
construction. The CH example is now in the canonical library and on the site.
It does not settle the separable question. The
[working research account](working-notes/research-account.md) and
[formal proof index](working-notes/formal-proof-index.md) describe the later
publication and formalization pass.

**Separable continuation, 4 December 2026:** the owner has now requested a
resolution of the separable question itself. It remains unresolved. A further
verified theorem in
[`Conj5CompleteNonseparablyConnected.lean`](../../lean/TopologyByExample/Spaces/CompleteMetricBiconnectedSeparable.lean)
shows that every separable subspace of the existing CH example is totally
disconnected. Thus this example contains no nontrivial separable connected
subspace, even without requiring the subspace to be closed or complete.
The [formalization record](conjecture-5-formalization.md#separable-continuation)
records this boundary and a checked obstruction to a countable gluing approach.

The earlier handoff and audit below are retained as research history; their
statements that the main problem remains unresolved describe the earlier stage.

**Earlier audit, 4 December 2026:** at this stage the main conjecture was unresolved.
P1, including its parenthetical connected Polish decomposition, has a positive
answer from Lipham's later paper *Dispersion points and rational curves* (Examples
1 and 2). Thus P1 is not an impossibility obstruction. The dichotomies below give
necessary alternatives, not a converse construction of a biconnected space.
The deductions from the later examples are explained in §3; their generic
boundary lemmas are verified in `Wip/Conj5P1Boundary.lean`. The examples themselves
have not been formalised there, and no study row is resolved by this audit.

## 1. Problem Statement and Study Context

**Conjecture 5 (the local study label):**
> Every completely metrizable, biconnected space without a dispersion point has at most one point:
> $$\text{IsCompletelyMetrizableSpace}\ X \land \text{BiconnectedSpace}\ X \land \neg\text{HasDispersionPoint}\ X \implies \text{Subsingleton}\ X.$$

Lipham asked the unrestricted existence question in his 2016 dissertation,
§2.2, Question 1, p. 22. [Auburn University dissertation](https://etd.auburn.edu/bitstream/handle/10415/5638/dissertation.pdf?sequence=2#page=27)

Lipham's journal question is **Question 1 in §7**, p. 13 of
[arXiv:1608.00292v8](https://arxiv.org/pdf/1608.00292), and explicitly assumes
separability. The statement above also asks about nonseparable completely
metrizable spaces. It is not a conjecture numbered 5 in that paper.

- **Target row in the 28-property study** (`content/slices/connectedness-separation-covering.md`, currently at `900 / 936`, `36` remaining):
  - Pattern: `1111111111100000100100000111`
  - True properties: `t0`–`perfectly-normal`, `connected`, `biconnected`, `totally-path-disconnected`, `metrizable`, `completely-metrizable`, `countably-metacompact`.
  - False properties: `path-connected`, `arc-connected`, `locally-connected`, `locally-path-connected`, `locally-arc-connected`, `has-dispersion-point`, `strongly-connected`, `totally-disconnected`, `totally-separated`, `zero-dimensional`, `scattered`, `discrete`.
  - This is the **only** remaining metrizable (and completely metrizable) row in the entire 28-property study.
- **Boundary examples already formalised in the repository:**
  - `content/spaces/complete-erdos-dispersion-space/` (`Spaces/CompleteErdosDispersionSpace.lean`): **completely metrizable**, **biconnected**, **has a dispersion point** (in ZFC). So dropping `¬HasDispersionPoint` makes the conjecture false in ZFC.
  - `content/spaces/miller-biconnected-set/` (`Spaces/MillerBiconnectedSet.lean`): **metrizable** (planar), **biconnected**, **no dispersion point**, **not completely metrizable** (under `ch`, `Cardinal.continuum = Cardinal.aleph 1`). Its failure of completeness is proved in `Theorems/MillerNoncomplete.lean` (a dense subset of the bucket-handle continuum meeting every composant countably is not $G_\delta$).
- **Literature status:**
  - David S. Lipham, *"Widely-connected sets in the bucket-handle continuum"*, *Fundamenta Mathematicae* 240 (2018), pp. 161–174 ([arXiv:1608.00292v8](https://arxiv.org/pdf/1608.00292)), §6 constructs a Polish widely-connected subset $W$ of the bucket-handle continuum and proves that $W$ is not biconnected; §7 asks whether every separable completely metrizable biconnected space has a dispersion point. Searches in this audit did not locate a later resolution; this is not a proof of the current literature status.
  - **Both directions (ZFC or under a standard set-theoretic axiom in `content/axioms/`) are valuable:** a proof settles the row as impossible (eliminating it in ZFC, or conditionally), and a counterexample space (separable Polish OR non-separable completely metrizable, ZFC or CH/$\diamondsuit$/etc.) settles the row as realised.

---

## 2. Formally Verified Lean Infrastructure Already in Place

All three modules below compile with `lake build --wfail` (zero warnings, zero `sorry`) and depend only on standard axioms `[propext, Classical.choice, Quot.sound]`.

### A. Promoted canonical module: `lean/TopologyByExample/Theorems/CompactBiconnectedObstructions.lean`
*(Part of `TopologyByExample`; backs three canonical theorems in `content/theorems/`.)*

- **Compact, locally compact, and $\sigma$-compact obstructions:**
  - `subsingleton_of_compactSpace_of_t2Space_of_biconnectedSpace` (line 81): `[CompactSpace X] [T2Space X] [BiconnectedSpace X] → Subsingleton X`.
  - `biconnectedSpace_of_isPreconnected` (line 97): every preconnected subspace of a biconnected space is biconnected.
  - `isTotallyDisconnected_of_isCompact_of_biconnectedSpace` (line 115): every Hausdorff biconnected space is **punctiform** (every compact subset is totally disconnected).
  - `subsingleton_of_sigmaCompactSpace_of_t2Space_of_normalSpace_of_biconnectedSpace` (line 128): `[SigmaCompactSpace X] [T2Space X] [NormalSpace X] [BiconnectedSpace X] → Subsingleton X`.
  - `subsingleton_of_weaklyLocallyCompactSpace_of_t2Space_of_biconnectedSpace` (line 136): `[WeaklyLocallyCompactSpace X] [T2Space X] [BiconnectedSpace X] → Subsingleton X`.
- **Miller's finite-removal theorem (1937, Theorem 4):**
  - `isPreconnected_compl_singleton_of_biconnected_not_dispersion` (line 272) and `not_hasDispersionPoint_compl_singleton_of_biconnected_not_dispersion` (line 310).
  - `isPreconnected_and_not_hasDispersionPoint_compl_finite` (line 452) and `isPreconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion` (line 507): removing any finite subset from a nontrivial $T_1$ dispersion-free biconnected space leaves a preconnected, biconnected, dispersion-free space.
- **Polish countable-separator obstruction (via Cantor–Bendixson + paired Bernstein recursion of length $\mathfrak{c}$):**
  - `ClosedSeparator (S : Set X)` (line 524) and `isPreconnected_of_forall_closedSeparator_inter_nonempty` (line 530).
  - `exists_countable_closedSeparator_of_polishSpace_biconnected` (line 871): every nontrivial Polish biconnected space has a countable closed separator.
  - `exists_countablyInfinite_closedSeparator_of_polishSpace_biconnected_not_dispersion` (line 921): every nontrivial Polish dispersion-free biconnected space has a countably infinite closed separator.
  - `not_countable_setOf_countable_closedSeparator_of_polishSpace_biconnected_not_dispersion` (line 830): every nontrivial Polish dispersion-free biconnected space admits **uncountably many** countably infinite closed separators.

### B. Retained module: `lean/TopologyByExample/Theorems/ConnectedCuts/Conj5CounterexampleObstruction.lean`
*(Compiles warning-free; not yet imported by `TopologyByExample.lean`.)*

- `dispersion_point_unique_of_t1_nontrivial_preconnected` (line 61): a nontrivial $T_1$ preconnected space has at most one dispersion point.
- `not_isTotallyDisconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion` (line 83): in a nontrivial $T_1$ dispersion-free biconnected space, no finite subset has a totally disconnected complement.
- **`polish_or_nonseparablyConnected_of_completelyMetrizable_biconnected_not_dispersion`** (line 118, with `IsNonseparablyConnected` at line 102): **Global ZFC Dichotomy** — every nontrivial completely metrizable dispersion-free biconnected space $X$ either:
  1. contains a **closed Polish** nontrivial dispersion-free biconnected subspace $Z \subseteq X$, **or**
  2. after removing at most one point ($F \subseteq X$ with `F.Subsingleton`), yields an open subspace $F^c$ that is nontrivial, completely metrizable, biconnected, dispersion-free, and **nonseparably connected** (every separable preconnected subset is a subsingleton).
- `subsingleton_setOf_not_exists_totallyDisconnected_nhds` (line 259) and `exists_compl_atMostOne_locallyTotallyDisconnected` (line 276): at most one point in a Hausdorff biconnected space fails to have a totally disconnected open neighbourhood.
- `isTotallyDisconnected_preimage_Iio_or_Ioi` (line 304) and `exists_cutLevel_totallyDisconnected_of_real` (line 321): cut-level theorem for arbitrary real-valued functions on biconnected spaces.
- `subsingleton_of_union_totallyDisconnected_closed_finite_inter` (line 579): a preconnected $T_1$ space covered by two closed totally disconnected subsets with finite intersection is a subsingleton.

### C. Retained Wip module: `lean/TopologyByExample/Wip/Conj5Proof.lean`
*(Compiles warning-free and passes `lake lint`; imports `Theorems.CompactBiconnectedObstructions`.)*

- **Nowhere local compactness & Baire open-$\sigma$-compact obstruction (all completely metrizable spaces, including non-separable):**
  - `not_exists_compact_mem_nhds_of_t2_nontrivial_biconnected` (line 86): no point has a compact neighbourhood.
  - `subsingleton_of_baire_t2_biconnected_exists_open_sigmaCompact` (line 132): no nonempty open subset is $\sigma$-compact.
- **Local total disconnectedness up to at most one point ($T_3$ spaces):**
  - `subsingleton_setOf_not_hasTotallyDisconnectedClosedNhds_of_t3_biconnected` (line 168), `isTotallyDisconnected_of_isClosed_notMem_of_not_hasTotallyDisconnectedClosedNhds` (line 188), `exists_open_locallyTotallyDisconnected_of_t3_nontrivial_biconnected_not_dispersion` (line 207).
- **Quasi-components, finite/compact hitting sets, Urysohn connectedness, and the Shell Lemma:**
  - `quasiComponent` (line 257) and basic API (lines 260–288).
  - `eq_biUnion_quasiComponent_of_compact_hits_clopen` (line 331): if a compact set $F \subseteq A$ meets every nonempty clopen subset of $A$, then $A = \bigcup_{p \in F} Q_A(p)$.
  - `exists_nontrivial_preconnected_of_finite_hits_clopen` (line 375) and `not_connected_union_two_closed_totallyDisconnected_finite_inter` (line 443).
  - `isPreconnected_of_countable_compl_of_not_split_clopen` (line 508): in a normal space, a closed set with countable complement not split by any clopen set is preconnected.
  - `exists_shell_not_clopen_separable_of_disconnected_iInter_clopen` (line 571): in a normal space, if $\bigcap_n W_n = C_1 \sqcup C_2$ (decreasing clopen $W_n$) is disconnected yet not separated by any clopen set, then arbitrarily late shells $W_n \setminus W_{n+1}$ contain two disjoint closed sets not separable by any clopen subset of the shell.
- **Two-component finite-intersection theorem & Polish Structural Dichotomy:**
  - `nonempty_inter_and_totallyDisconnected_sdiff_of_biconnected` (line 885): any two nondegenerate preconnected subsets $A, B$ meet, and both $A \setminus (A \cap B)$ and $B \setminus (A \cap B)$ are totally disconnected.
  - `exists_common_dispersionPoint_of_inter_finite_biconnected` (line 910): in a $T_1$ biconnected space, any two nondegenerate preconnected subsets with **finite** intersection share a **common dispersion point** in $A \cap B$.
  - **`polish_biconnected_not_dispersion_dichotomy`** (line 1075): every nontrivial Polish dispersion-free biconnected space $X$ yields at least one of:
    - **Branch 1:** an open Polish subspace $O \subseteq X$, a closed totally disconnected subset $Z \subseteq O$, and a countably infinite closed proper subset $F \subsetneq Z$ meeting **every nonempty clopen subset of $Z$**; **OR**
    - **Branch 2:** a closed nontrivial Polish dispersion-free biconnected subspace $Y \subseteq X$ with a countably infinite closed subset $K \subseteq Y$ such that **$Y \setminus K$ is totally disconnected**.
  - `widelyConnected_polish_biconnected_union_two_closed_totallyDisconnected` (line 1232): every nontrivial Polish widely-connected biconnected space is dispersion-free and decomposes as $X = A \cup B$ with $A, B$ closed totally disconnected and $A \cap B$ countably infinite (forcing Branch 1 on both sides).
  - `not_exists_disjoint_small_transversals_of_polish_biconnected` (line 1380): no two disjoint nondegenerate subsets of cardinality $< \mathfrak{c}$ can both meet every countable closed separator.

---

## 3. Necessary Alternatives and the P1 Correction

The two formalised dichotomies give three necessary alternatives for a
counterexample. They do not prove equivalence to three existence problems.
In particular, P1 already occurs without resolving the conjecture.

### P1 (Polish Branch 1 — "Question Q"): positive examples
> Does there exist a totally disconnected Polish space $Z$ containing a countably infinite closed proper subset $F \subsetneq Z$ such that every nonempty clopen subset of $Z$ meets $F$?
> Can a connected Polish space be written as $X = A \cup B$ with $A, B$ closed totally disconnected and $A \cap B$ countably infinite?

**Both questions have positive answers.** The second formulation, as written,
does not assume biconnectedness.

In [*Dispersion points and rational curves*, arXiv:1904.04463v8](https://arxiv.org/pdf/1904.04463),
Example 1 (pp. 3–7, Claims 1, 2 and 4 and the final paragraph) supplies a connected
Polish space $L$ with dispersion point $p$ and a base of open sets with discrete
boundaries. Choose a nonempty such $U$ with $p\notin\overline U$, using regularity,
and put $Z=\overline U$ and $F=\partial_L U$.

The closed subspace $Z$ is Polish and totally disconnected. The boundary $F$ of $U$ is
closed discrete, hence countable, and is proper because $U$ is nonempty. If a
nonempty relatively clopen $H\subseteq Z$ misses $F$, then $H\subseteq U$ makes
$H$ open in $L$, while closedness of $Z$ makes it closed in $L$. Connectedness
would force $H=L$, contradicting $p\notin Z$. Thus $F$ meets every nonempty
clopen subset of $Z$. The finite-transversal theorem already proved in
`Conj5Proof.lean` forces $F$ to be infinite.

Example 2 of the same paper (pp. 7–8) supplies a rim-discrete widely-connected
Polish space $M$. Choose nonempty open $U$ with discrete boundary and proper
closure. Then $A=\overline U$ and $B=M\setminus U$ are proper closed subsets,
so wide connectedness makes both totally disconnected. They cover $M$ and
meet in the countable boundary of $U$, which is infinite by the same argument.
This does not establish biconnectedness of $M$.

A further candidate audit gives an independently reviewed argument that this
particular $M$ is not biconnected. Split the construction's countable midpoint
bridges into two colours, each dense in the Cantor-coordinate cylinder of every
placed jump graph. Adapting the crossing argument shows that each colour meets
every countable closed separator; the paired Bernstein argument then obstructs
biconnectedness. Deleting diagonal points needs a separate check: even exceptional
fibres retain uncountably many residual points arbitrarily near each endpoint,
by Sierpiński's countable closed-partition theorem. This extension of the source
argument is **not Lean-verified**, and is not a theorem asserted by Lipham in the
cited passage. It yields no resolution of the main conjecture.

The generic deductions have been checked in `Wip/Conj5P1Boundary.lean`:

- `frontier_inter_nonempty_of_isClopen_closure`;
- `infinite_frontier_of_totallyDisconnected_closure`;
- `exists_polish_totallyDisconnected_countable_clopen_transversal`;
- `exists_closed_totallyDisconnected_union_of_widelyConnected_countable_frontier`.

These declarations assume the ambient space and suitable open set. They do not
formalise Lipham's constructions or introduce their existence as an axiom.
The endpoint build and lint pass; all four declarations use only
`propext`, `Classical.choice` and `Quot.sound`.

The **compact countable** transversal variant is now ruled out by the direct
Lean proof in
[`Conj5CompactCountableTransversal.lean`](../../lean/TopologyByExample/Wip/Conj5CompactCountableTransversal.lean):
in a normal totally disconnected space, a compact countable clopen transversal
must be the whole space. The associated two-closed-set obstruction rules out
a nontrivial connected normal space covered by two closed totally disconnected
sets with compact countable intersection. The examples above instead have
infinite closed discrete boundaries. Also, bounded $F$ in the
standard complete Erdős space is not an unresolved case: if $\|f\|\le R$ for
all $f\in F$, choose an integer $k>R^2$. The nonempty clopen cylinder requiring
the first $k$ coordinates to equal $1$ misses $F$.

### Sub-problem P2 (Polish Branch 2 — Countable Closed Dispersion Set)
> Does there exist a nontrivial Polish dispersion-free biconnected space $Y$ with a countably infinite closed subset $K \subseteq Y$ such that $Y \setminus K$ is totally disconnected?

- **Remaining issue:** P1 cannot be eliminated in general, so the earlier proposed
  reduction using its impossibility is unavailable. A countable closed $K$ is
  scattered, but deleting an isolated point of $K$ does not by itself give a
  smaller closed dispersion set. A Cantor–Bendixson argument needs an additional
  lemma preserving the required connectedness and biconnectedness. No such
  lemma or P2 example is supplied by this audit.

### Sub-problem N (Nonseparably Connected Complete Metric Spaces)
> Does there exist a nontrivial completely metrizable, biconnected, dispersion-free space $X$ that is **nonseparably connected** (every separable preconnected subset is a subsingleton)?

- **Why this regime is genuinely different from Polish:**
  - The Polish countable-separator theorem does not apply (closed discrete separators of cardinality $\aleph_1$ contain no Cantor set, so Bernstein splitting fails).
  - Weight $\aleph_1$ allows $\omega_1$-chain / $\diamondsuit$ / CH constructions (unlike Polish spaces, which are coded by single reals).
  - A naive countable elementary submodel argument ($Y = \overline{X \cap M}$) does **not** preserve connectedness in nonseparably connected spaces (every separable closed subset is totally disconnected!).
  - Banakh–Vovk–Wójcik (2009) cobwebs $\operatorname{Cob}^\omega(Y, d)$ are nonseparably connected complete metric spaces, but their projection fibres are nondegenerate connected sets, immediately refuting biconnectedness.

---

## 4. Dead Ends & Counterexamples to Tempting False Lemmas

Do **not** waste time re-testing these dead ends:

1. **False lemma:** *"Every totally disconnected Polish space has singleton quasi-components (is totally separated)."*
   **Counterexample:** Take Lelek's fan $L \subset [0, 1]^2$ with apex $v = (0, 0)$ and endpoint $e_0 = (0, 1) \in E(L) \cong \mathfrak{E}_c$. Set $E_n = E(L) \times \{1/n\} \subset [0, 1]^3$, $p = (0, 1, 0)$, $q = (0, 0, 0)$, and $B = \{p, q\} \cup \bigcup_{n=1}^\infty E_n$. Then $B$ is $G_\delta$ in $[0, 1]^3$ (Polish) and totally disconnected, yet $\{p, q\}$ is a 2-point quasi-component.
2. **False lemma:** *"In a connected Polish space, if a countable closed separator $K$ has no finite separating subset, $K$ cannot separate."*
   **Counterexample:** $Y = \{(x, y) \in \mathbb{R}^2 : x \neq 0 \text{ or } y \in \mathbb{Z}\}$ ($G_\delta$ in $\mathbb{R}^2$) with $K = \{0\} \times \mathbb{Z}$.
3. **False lemma:** *"No non-separable completely metrizable space can be biconnected."*
   **Counterexample:** The non-separable complete Erdős dispersion space $\mathfrak{E}_c(\kappa) \cup \{\infty\}$ (or hedgehog of $\aleph_1$ copies of $\mathfrak{E}_c \cup \{\infty\}$ glued at $\infty$) is completely metrizable, non-separable, and biconnected—but has dispersion point $\infty$.
4. **Failed construction — finite or countable discrete infinity extensions of $\mathfrak{E}_c$:**
   - Two-point extension $\Phi(x) = (\frac{x}{(1+\|x\|)^2}, \frac{1}{1+\|x\|}, \sin\|x\|)$ with $\{(0,0,\pm 1)\}$ fails biconnectedness via disjoint connected slices $\{x_0 = 1\} \cup \{(0,0,-1)\}$ and $\{x_0 = 1/2\} \cup \{(0,0,+1)\}$.
   - Countable discrete extension via $\|x\|\sin\|x\|$ with $\mathbb{Z}$ at infinity survives finite removal, but fails biconnectedness for the exact same reason (each single apex connects any clopen cylinder of $\mathfrak{E}_c$).
5. **Failed construction — gluing two copies of $\mathfrak{E}_c$ along a closed discrete $F$ with $\|f_n\|_2 \to \infty$:**
   Locally finite clopen cylinders around $f_n$ avoiding $0$ give a nonempty clopen subset of $\mathfrak{E}_c$ disjoint from $F$, disconnecting the gluing.
6. **Failed construction — naive $\omega_1$-chain of zero-dimensional Polish spaces:**
   Zero-dimensional extensions always extend clopen partitions, while adding a connected bridge to kill a clopen partition creates disjoint nondegenerate connected subsets.

---

## 5. Promising Directions for the Parallel Agent

1. **Polish proof direction:**
   - Look closely at **dimension theory / almost zero-dimensional Polish spaces** (Dijkstra & van Mill, *Erdős space and homeomorphism groups of manifolds*; Oversteegen–Tymchatyn; Lipham 2018 & later Lipham papers on widely-connected / biconnected / punctiform / almost zero-dimensional spaces).
   - P1 itself cannot be an impossibility lemma; see §3. Any replacement obstruction
     must use further consequences of biconnectedness. The compact countable
     transversal variant is now ruled out by the Lean theorem recorded in §3.
   - In **P2**, $K$ is countable Polish, hence scattered. A Cantor–Bendixson
     approach would need an additional, unproved splitting lemma: that suitable
     clopen splits of $Y\setminus K$ yield two closed nontrivial Polish
     dispersion-free biconnected subspaces meeting in an infinite closed subset
     of $K$. The former argument for that lemma depended on eliminating P1 and
     is unavailable.
2. **Non-separable proof or construction direction (attacking N):**
   - **Proof side:** Can a **nonseparably connected** completely metrizable space $X$ even be **biconnected**? Investigate whether a metric $\sigma$-discrete base together with biconnectedness forces a separable nondegenerate connected subspace, or permits two disjoint nondegenerate connected subsets. The earlier suggested continuous injection into a product of discrete spaces is impossible for a nontrivial connected space: every continuous map to such a product is constant.
   - **Construction side:** Look closely at Banakh–Vovk–Wójcik (2009) and Dijkstra–van Mill's non-separable almost-zero-dimensional spaces — is there a **non-separable** complete metric space (in ZFC or under $\diamondsuit$/CH) where every closed separator has size $\ge \aleph_1$ (no countable separator!), every separable connected subset is a singleton, AND yet every two nondegenerate connected subsets must intersect?
3. **Polish construction direction:**
   - Lipham's later Example 2 meets the parenthetical decomposition requirement;
     the candidate audit above gives an obstruction to its biconnectedness,
     still awaiting formalisation. A different candidate must exclude every pair
     of disjoint nondegenerate connected subsets. The positive answer to P1
     supplies no converse to the structural dichotomy and therefore decides
     neither direction of Conjecture 5.

---

## 6. Workspace Coordination Rules for a Parallel Agent

To stay completely collision-free with parallel study work on the other 35 rows:
- **Write ONLY under:**
  - `lean/TopologyByExample/Wip/Conj5*.lean` (you may import `TopologyByExample.Theorems.CompactBiconnectedObstructions`, `TopologyByExample.Wip.Conj5Proof`, and `TopologyByExample.Theorems.ConnectedCuts.Conj5CounterexampleObstruction`)
  - `staging/spaces/<your-space-id>/` (if you construct a counterexample)
  - `work/conj5-next/` (scratch notes)
- **Do NOT touch** `content/`, `lean/TopologyByExample.lean`, `lean/TopologyByExample/Theorems/`, `lean/TopologyByExample/Spaces/`, `data/`, or run state-changing `git` commands (`git add`, `git commit`, `git push`).
- **Targeted Lean checks only:** `cd lean && lake build --wfail TopologyByExample.Wip.<YourModule>` and `cd lean && lake exe runLinter TopologyByExample.Wip.<YourModule>`. Never build Mathlib from source or run `lake update`.
- **Lean hygiene:** standard Mathlib copyright header (`Authors: David R. MacIver` only; AI disclosure in module docstring), zero `sorry`, zero warnings, zero `{{` or `}}` without spaces, and `#print axioms` checked to confirm only `[propext, Classical.choice, Quot.sound]`.

This note was written by Gemini (Google's AI model) and updated by Codex
(OpenAI's AI model), working under the direction of David R. MacIver, who reviews
it and is responsible for it.
