# Countably compact Hausdorff Lipham spaces: notebook

> Working notebook from the Lipham spaces programme (December 2026), kept as a record of the
> informal mathematics behind the open problems it led to. Claims marked "checked" were written
> out in full by the author; none has had an independent check or a Lean formalisation unless
> it says so. See [the programme note](../vl-programme.md).

Setting: a **Lipham space** is T1, nondegenerate, biconnected (`TopologyByExample.BiconnectedSpace`,
Theorems/DispersionPoint.lean:28) and has no dispersion point (`HasDispersionPoint`, same file).
Main question Q: is there a countably compact Hausdorff Lipham space? Variants (all open as pairs for
Lipham spaces): countably compact (cc) with each of t2, regular, urysohn, functionally-hausdorff,
first-countable, sequential, normal, second-countable, locally-compact; limit-point-compact with t2;
sequentially-compact with t2.

Allowed axioms: ZFC; formalised V=L consequences (CH, GCH, ◇, ◇ on stationary systems, coanalytic
induction); "no measurable cardinal" (`BelowMeasurable`).

## Status (2026-12-18, stage 1 complete)

**Q is not settled.** No variant is settled outright. What this notebook gives:

* §2: exact ZFC reductions among the variants. They collapse the list to two chains, a
  separation chain (t2 ⇐ urysohn ⇐ functionally-hausdorff ⇐ normal+T1, and urysohn ⇐ regular+T1 ⇐ normal+T1) and the
  non-Hausdorff T1 pairs (first-countable, sequential, second-countable, locally-compact).
  (lpc, t2) is the same question as (cc, t2). (sc, t2), and (cc, first-countable) with T2 added,
  are strengthenings of it.
* §3: ZFC structure lemmas for a countably compact Hausdorff biconnected nondegenerate space,
  checked by me (not yet by an independent pass). The main new ones: S2 (at most one "good" point;
  every other point has an open hereditarily disconnected neighbourhood) and N1 (in a normal cc
  space countable decreasing intersections of closed connected sets are connected).
* §4: conditional reductions. If every countably compact regular (normal) hereditarily
  disconnected space has a clopen base at each point (ind = 0), then (cc, urysohn), and hence
  regular, functionally-hausdorff and normal, are refuted in ZFC. The compact case is exactly
  this argument, with Šura-Bura supplying ind = 0. So a YES for any variant at or above Urysohn
  needs a countably compact regular hereditarily disconnected space that is not zero-dimensional,
  inside a closed neighbourhood. I do not know whether such spaces exist (§4.3).
* §5: an analysis of the construction routes, with task counts. Metric ambients are impossible.
  Ambients of countable character are impossible for subspace constructions. Condensation onto a
  known biconnected space gains nothing. Inside H* = β[0,∞) ∖ [0,∞) the task count is fine for a
  recursion of length 2^𝔠 (weight 𝔠, so at most 2^𝔠 closed separators; (2^𝔠)^ω = 2^𝔠 countable
  sets). But in an F-space countable approximations never witness connectedness, so connectedness
  must come from large connected pieces. Several facts about H* that are needed are only recalled
  (§5.4).

Lean size of what is proved here: about 250 lines in all (§7). Nothing here settles a cell.

---------------------------------------------------------------------------------------------------

## 1. Literature (what was verified, what is recalled)

The network blocks arxiv.org, ar5iv.arxiv.org and link.springer.com, so I read no papers. These
are search-snippet level only:

* S. M. Corson, *A widely connected topological space made from diamond* (arXiv 2007.10195;
  Eur. J. Math. 2024; earlier title "A barely connected topological space made from diamond").
  Under ◇ there is an infinite regular separable connected space from which removing any nonempty
  open set leaves a totally disconnected (totally separated) remainder. By the search snippet, the
  paper lists properties (1)–(9) of the space. It says the space cannot also be metrizable, second
  countable or Lindelöf, or have a nonempty open set with compact closure. It names "replace (8)
  with X is countably compact" as a possible strengthening that it leaves open. **Unverified**: I
  could not read which property (8) is, or whether the space is biconnected. If Corson's space
  were countably compact it would be close to a regular cc Lipham candidate, so this is the first
  reference to check once arxiv.org is reachable.
* D. S. Lipham, *Large widely-connected spaces* (arXiv 1611.02303): for every infinite κ, a
  completely regular widely-connected space of size 2^κ (snippet). I do not know whether it is
  biconnected or countably compact. Probably built in a Stone–Čech remainder; worth reading for §5.
* The *Encyclopedia of General Topology* (repository reference index,
  encyclopedia-general-topology:218:23, summary only): in compact or locally compact Hausdorff
  spaces, biconnected and widely connected sets do not occur (Janiszewski). Nothing on countably
  compact spaces.
* Recalled, not checked: H* is an indecomposable continuum (Bellamy). Under CH it has 2^𝔠
  composants; under NCF it has exactly one. Infinite closed subsets of a compact F-space contain a
  copy of βω. Countable subsets of an F-space are C*-embedded.

I found no source that settles Q. I make no claim that Q, or anything here, is new.

---------------------------------------------------------------------------------------------------

## 2. Reductions among the variants (ZFC; checked)

Throughout, X is a Lipham space, so T1.

**R1. For T1 spaces, limit point compact ⇔ countably compact.** (⇐) is
`TopologyByExample.limitPointCompact_of_countablyCompactSpace` (Theorems/Compactness.lean:172).
(⇒) is `TopologyByExample.countablyCompactSpace_of_limitPointCompact` (Theorems/CompactnessVariants.lean:169).
So (lpc, t2) is literally the question (cc, t2). Lean: 0 new lines.

**R2. Sequentially compact ⇒ countably compact** (Mathlib: `SeqCompactSpace` gives
`CountablyCompactSpace` through cluster points of sequences; check the name, e.g.
`IsSeqCompact.isCountablyCompact`). So a NO for (cc, t2) refutes (sc, t2), and a YES for (sc, t2)
gives one for (cc, t2).

**R3. First countable.** A first countable countably compact space is sequentially compact (a
cluster point of a sequence in a first countable space is the limit of a subsequence). A first
countable countably compact T2 space is regular:
`TopologyByExample.regularSpace_of_firstCountableTopology_of_countablyCompactSpace`
(Theorems/SparseTwin008.lean:1080). So (cc, first-countable) plus T2 lies inside (cc, regular).
The listed pair (cc, first-countable) has no T2. It is a separate T1 question (§6).

**R4. Sequential.** A sequential countably compact T1 space is sequentially compact.
*Proof.* Let (x_n) have no convergent subsequence. If some value repeats infinitely often, the
constant subsequence converges, so we may assume the x_n are distinct. Put A = {x_n}. Every subset
B ⊆ A is sequentially closed. If a sequence in B converges to z, then either it takes some value a
infinitely often, so the constant sequence a converges to z, and T1 forces z = a ∈ B; or it has
an injective subsequence. That subsequence can be re-indexed increasingly into a subsequence of
(x_n), and it converges to z, which is excluded. So every B ⊆ A is closed, and A is an infinite
closed discrete set, contradicting countable compactness. ∎
So (cc, sequential) is the question (sequentially compact, sequential) for T1 Lipham spaces.
Lean: about 40 lines, unless Mathlib has it already.

**R5. Second countable.** Second countable ⇒ Lindelöf, and Lindelöf + countably compact ⇒
compact. So (cc, second-countable) is exactly (compact, second-countable) for Lipham spaces. In the
compact T1 ZFC examples of the slice (compactified ultrafilter topologies), ∞ has ultrafilter
neighbourhoods, so they are not first countable (e.g.
`TopologyByExample.LiphamSpaces.compactUltrafilter_not_firstCountable`). A second-countable compact
Lipham space would have to be T1 and not T2. Not attempted.

**R6. Locally compact.** Locally compact (every point has a base of compact neighbourhoods) plus T2
is refuted by `subsingleton_of_weaklyLocallyCompactSpace_of_t2Space_of_biconnectedSpace`
(Theorems/TinyBundle010.lean:203). So (cc, locally-compact) is again a T1 (non-T2) question.
Pointwise: in a T2 biconnected nondegenerate space no point has a compact neighbourhood. If K is a
compact neighbourhood of x and K ≠ X, the component of x in K meets K ∖ int K (Šura-Bura plus
connectedness of X, as in `compact-t2-biconnected-implies-subsingleton`). It is then a nondegenerate
continuum, against `PolishSpacesCore.biconnected_t2_punctiform`. If K = X, X is compact.

**R7. The separation chain.** normal + T1 ⇒ Tychonoff ⇒ functionally Hausdorff ⇒ Urysohn ⇒ T2,
and regular + T1 ⇒ Urysohn. So:
* a ZFC (or V=L) NO for (cc, t2) settles t2, lpc+t2, sc+t2, urysohn, functionally-hausdorff,
  regular and normal at once;
* a YES for (cc, normal) settles the whole chain;
* §4 gives a NO from Urysohn upwards, conditional on one lemma.

---------------------------------------------------------------------------------------------------

## 3. ZFC structure lemmas (checked by me; to be independently checked)

Standing assumption in this section: X is countably compact, T2, biconnected and nondegenerate.
Where a lemma needs less, I say so.

**S1 (library). If X is biconnected without a dispersion point, X ∖ {p} is preconnected for every p.**
`isPreconnected_compl_singleton_of_biconnected_not_dispersion` (Theorems/BiconnectedFiniteRemoval.lean:105).
Complement form, also library (`BiconnectedSpace.subsingleton_or_subsingleton`, its proof): if
C ⊆ X is a nondegenerate connected set, X ∖ C is hereditarily disconnected.

**S2 (ZFC, T2 biconnected; countable compactness not used). At most one good point.**
Call x ∈ X *good* if every neighbourhood of x contains a nondegenerate preconnected set. Then X has
at most one good point. Every other point has an open neighbourhood W that is hereditarily
disconnected (`IsTotallyDisconnected W`).
*Proof.* If g₁ ≠ g₂ are good, take disjoint open U₁ ∋ g₁ and U₂ ∋ g₂ (T2). Choose nondegenerate
preconnected C_i ⊆ U_i. They are disjoint, contradicting `BiconnectedSpace.subsingleton_or_subsingleton`.
If x is not good, some neighbourhood, hence its interior W ∋ x, contains no nondegenerate
preconnected set. ∎
*Urysohn version.* Call x *closed-good* if every closed neighbourhood of x contains a nondegenerate
preconnected set. In a Urysohn (T2½) biconnected space there is at most one closed-good point, by
the same proof with neighbourhoods having disjoint closures (`exists_nhds_disjoint_closure`). Every
other point has a closed neighbourhood that is hereditarily disconnected.
Lean: about 40 lines for both forms.

**S3 (ZFC, T2 biconnected). Compact subsets are zero-dimensional; X is punctiform and nowhere
locally compact.** A compact subset K is hereditarily disconnected
(`isTotallyDisconnected_of_isCompact_of_biconnectedSpace`, used in PolishSpacesCore.lean:364). A
compact T2 hereditarily disconnected space is totally separated and zero-dimensional (Mathlib
`compact_t2_tot_disc_iff_tot_sep`; the clopen base follows from Šura-Bura). Nowhere locally
compact: R6. In X, every countable closed set is compact (countable ⇒ Lindelöf, and Lindelöf +
countably compact ⇒ compact), hence scattered and zero-dimensional.

**S4 (ZFC). Size and real functions.** If X is also functionally Hausdorff, every continuous
f : X → ℝ has image a compact interval (connected, and countably compact in ℝ, so compact). Hence
|X| ≥ 𝔠. In the T2 case, X is uncountable: a countable countably compact T2 space is compact, and
S3 makes it zero-dimensional, hence disconnected.

**N1 (ZFC). In a normal countably compact space, if C₀ ⊇ C₁ ⊇ … are closed preconnected sets,
then ⋂ C_n is preconnected.** (No T1 needed.)
*Proof.* Put C = ⋂ C_n, a closed set. Suppose C = A ⊔ B with A, B nonempty, disjoint, and closed
in C, hence closed in X. Normality gives disjoint open U ⊇ A and V ⊇ B. Each C_n is preconnected
and meets both U and V (it contains A and B), so C_n ⊄ U ∪ V. Thus K_n = C_n ∖ (U ∪ V) is a
decreasing sequence of nonempty closed sets. Countable compactness gives a point of ⋂ K_n ⊆ C,
but C ⊆ A ∪ B ⊆ U ∪ V, a contradiction. ∎
Lean: copy `CompactLimits.isPreconnected_iInter` (Theorems/SparseTwin007.lean:386), replacing
compactness of K n by countable compactness of the space. The nonempty-intersection step is
`IsCountablyCompact` applied to the countable open cover {X ∖ K_n}. About 50 lines.
*Use.* In a normal cc biconnected X, the nondegenerate closed connected sets are closed under
countable decreasing intersections whenever the intersection has at least two points. This is the
countably compact substitute for the continuum-theoretic limits used in the compact proof.

**S5 (regular cc; ZFC). Closed G_δ sets have countable outer bases.** If X is regular and
countably compact, and G = ⋂ U_n with U_n open and cl U_{n+1} ⊆ U_n, then every open W ⊇ G contains
some U_n. *Proof.* Otherwise cl U_{n+1} ∖ W is a decreasing sequence of nonempty closed sets with
empty intersection (it is contained in G ∖ W). ∎ Recorded for future boundary-bumping attempts;
not used below. Lean: about 20 lines.

**S6 (no measurable; from p-space-sigma.md L3, re-checked).** If there is no measurable cardinal,
X is a countable union of proper closed sets. I re-checked L3's proof; it is correct and uses only
T1, nondegenerate and biconnected. For Hausdorff X this gives nothing new: X is already a union of
two proper closed sets (complements of disjoint nonempty open sets). So L3 does not help with Q.

---------------------------------------------------------------------------------------------------

## 4. Conditional reduction: from Urysohn upwards, Q reduces to a zero-dimensionality lemma

**Theorem 4.1 (ZFC).** Let X be connected and T2, and let N be a closed set with x ∈ int N and N ≠ X.
If some clopen subset A of N satisfies x ∈ A ⊆ int N, then X is disconnected.
*Proof.* A is closed in N, hence in X. A is open in N and A ⊆ int N, so A = A ∩ int N is open in
int N, hence in X. A ∋ x is nonempty, and A ≠ X because A ⊆ N ≠ X. ∎

**Corollary 4.2.** Let X be a Urysohn, countably compact, biconnected, nondegenerate space. By S2
(Urysohn form) some point x (any point other than the closed-good one, if there is one) has a closed
hereditarily disconnected neighbourhood N. N can be chosen ≠ X: pick y ≠ x and
intersect N with a closed neighbourhood of x that misses y (T2: take cl U for disjoint open U ∋ x, V ∋ y). N is countably compact (closed), and by
Theorem 4.1 the point x **cannot be separated from N ∖ int N by a clopen subset of N**. So N is a
countably compact, hereditarily disconnected space (Urysohn, regular or normal, as X is) that is
not zero-dimensional at x.

**Lemma KL (unknown).** *Every countably compact regular hereditarily disconnected space is
zero-dimensional.* That is, each point has a base of clopen sets. Normal version KL_n: the same for
normal spaces.

* KL ⇒ (cc, regular) and (cc, normal) are refuted in ZFC (regular + T1 ⇒ Urysohn, so 4.2
  applies, and N is regular). KL_n alone refutes (cc, normal).
* For (cc, urysohn) and (cc, functionally-hausdorff) you need KL_U: the same statement for
  Urysohn (respectively functionally Hausdorff) countably compact hereditarily disconnected spaces.
  Functionally Hausdorff does not imply regular.
* For normal N, ind 0 at every point follows from dim N = 0, and dim N = dim βN (Čech). So KL_n
  says: a normal countably compact hereditarily disconnected space has dim 0, i.e. βN is
  totally disconnected. The compact proof (`compact-t2-biconnected-implies-subsingleton`) is
  exactly Theorem 4.1, with Šura-Bura (components = quasi-components in compact T2 spaces)
  supplying KL.

**4.3 Why KL may fail (expectation, unchecked).** The gap is that in a countably compact space the
family of clopen sets containing x may be uncountable, so countable compactness cannot extract a
finite subfamily missing the closed set B. I sketched (not finished) a ZFC candidate
counterexample to KL: Y ⊆ [0,1] × βω with finite 1/n-dense fibres D_n over n ∈ ω and compact
nowhere dense fibres Y_u over u ∈ ω*, chosen by a recursion of length 2^𝔠 so that
(i) every sequence has a u-limit landing in Y_u (countable compactness), and (ii) for an interval
[t₀, t₁] every βω-neighbourhood of u₀ carries fibres covering [t₀, t₁] outside a countable set
(so no clopen set separates (t₀,u₀) from (t₁,u₀)). Connected subsets lie in single fibres, because
βω is hereditarily disconnected, so Y is hereditarily disconnected. Whether (i) and (ii) can be met
together has not been checked. If KL fails, the regular route to a YES is open. If KL holds, the
whole chain from Urysohn upwards is refuted in ZFC. **Settling KL is the most valuable next step.**
The plain T2 case (cc, t2) is not covered by either outcome: S2 gives only open hereditarily
disconnected neighbourhoods, whose closures may contain connected sets.

---------------------------------------------------------------------------------------------------

## 5. Construction routes and task counts

**5.1 Metric or first-countable ambients are impossible for subspaces (ZFC, checked).** If
X ⊆ Z with Z first countable T2 and X countably compact, then X is closed in Z. (A point of cl X is
the limit of a sequence in X, whose cluster point in X must be that limit.) If Z is metric, X is
then compact (cc metric), and compact T2 biconnected spaces are subsingletons. If Z is locally
compact and first countable, X is locally compact, refuted by R6. So Miller-type recursions inside
metric continua, the ◇ connected Ostaszewski continuum's L = X ∖ {∞}
(Spaces/CompactHausdorffBatch8ConnectedOstaszewski.lean: sequentially compact, locally second
countable), and similar ambients cannot host an example as a subspace.

**5.2 Condensation gains nothing (ZFC, checked).** A finer topology preserves "no two disjoint
nondegenerate connected sets", so a continuous bijection X → Z onto a biconnected Z would make X
biconnected for free. But Z is then countably compact. If Z is T2, Z is already an example. If Z is
metric, Z is compact, which is impossible. The only live version is Z a *T1 non-Hausdorff*
countably compact Lipham space (the ZFC ultrafilter examples). Then one needs a finer T2
countably compact topology that stays connected and has no dispersion point. In the hyperconnected
examples every nondegenerate connected set is an ultrafilter set, so the finer topology would need
its nondegenerate connected sets to have the finite intersection property. This was not pursued
further.

**5.3 F-space ambients (ZFC facts, checked modulo the recalled F-space facts of §1).** Let K be a
compact F-space (e.g. H*) and X ⊆ K. If E ⊆ K is countable and E = P ⊔ Q with P, Q relatively clopen
in E, then the indicator of P is continuous on E and extends to K (E is C*-embedded), so
cl P ∩ cl Q = ∅. Consequences:
* the closure of every countable subset of K is βE, which is zero-dimensional;
* K is not separable when K is a nondegenerate continuum;
* **a recursion of length ω₁ that adds points to kill separations of countable approximations
  cannot work**, because no point lies in cl P ∩ cl Q. Connectedness of X ⊆ K must come from
  uncountable pieces: a point z ∈ cl_X A ∩ B for a would-be separation (A, B) lies in the closure
  of A but in the closure of no countable subset of A.
But connected cc subspaces of H* do exist: for p ∈ H*, H* ∖ {p} is countably compact, because no
sequence converges in an F-space and every countable discrete set has 2^𝔠 accumulation points. It
is connected if p is not a cut point (expected: composants are dense). So the natural shape is
X = K ∖ S.

**5.4 Task count for "Miller in H*" (expectation).** Weight w(H*) = 𝔠 and |H*| = 2^𝔠.
* Closed sets of H*: at most 2^𝔠. So there are ≤ 2^𝔠 closed separators to meet (connectedness), and
  ≤ 2^𝔠 nondegenerate subcontinua to meet (punctiform; needed by S3).
* Countable subsets of a set of size 2^𝔠: (2^𝔠)^ω = 2^𝔠. A recursion of length 2^𝔠 catches every
  countable subset at a bounded stage, because cf(2^𝔠) > 𝔠 ≥ ω (König). So countable compactness
  costs 2^𝔠 tasks.
* At each stage fewer than 2^𝔠 points have been chosen. Every infinite closed set of H* has 2^𝔠
  points (it contains βω). So diagonalisation has room, *provided* the sets to be avoided
  (composants of earlier points, earlier separators) do not cover the relevant closed sets. This
  is the unknown continuum-theoretic input. For example: does every copy of βω in H* meet 2^𝔠
  composants under CH? Do the closed separators meet many composants?
* Biconnectedness. Miller's metric proof (good traces, local curves over Cantor windows, Baire
  category on composants; see content/spaces/miller-biconnected-set) has no H* analogue yet.
  Widely-connectedness would follow from "each composant meets X in ≤ 1 point", as in the metric
  case. But countable compactness forces accumulation points of countable sets into X, and S
  must meet every composant (punctiformity), so |S| ≥ #composants = 2^𝔠 under CH (recalled).
  This is consistent with the length-2^𝔠 count but leaves no slack.
So counting does not rule out a construction under CH or in ZFC; the missing pieces are
qualitative. Under CH, 2^𝔠 = 2^{ω₁}, and GCH gives 2^{ω₁} = ω₂, which keeps the cardinal arithmetic
clean (cf = ω₂ > ω₁, (ω₂)^ω = ω₂).

**5.5 Limit-point extensions of a Lipham T2 space (checked partially).** Start with a T2 Lipham
space M (e.g. Miller's set) and adjoin, by a recursion of length ω₁, a point q_D for each countable
closed discrete D = {d_n}, with neighbourhoods {q} ∪ ⋃_{n≥k} V_n (V_n shrinking open neighbourhoods
of d_n forming a discrete family). Checked:
* M stays dense and keeps its topology, so the extension is connected;
* it has no dispersion point: M is connected and misses each q, and M ∖ {x} contains a
  nondegenerate connected set for x ∈ M;
* T2 holds if the V_n are chosen with closures forming a discrete family;
* countable compactness after ω₁ steps (cf ω₁ > ω).
Also checked, a constraint: if C ∋ q is connected, then no nonempty relatively clopen subset of
C ∖ {q} misses a tail ⋃_{n≥k} V_n. So if C ∖ {q} misses every boundary ∂V_n for large n, then
C = {q}.
Open: biconnectedness. A new connected set {q} ∪ T, with T a hereditarily disconnected subset of
M whose clopen pieces all reach every tail (a Knaster–Kuratowski configuration at q), would sit
disjoint from a connected set of M. Killing this needs control of the boundaries ∂V_n against
2^{ω₁} candidate sets T. No reduction to ω₁ tasks was found. By 5.1, a full ω₁-recursion of this
kind cannot be modelled inside a metric space.

---------------------------------------------------------------------------------------------------

## 6. The T1 (non-Hausdorff) pairs

(cc, first-countable), (cc, sequential) (= sequentially compact + sequential, R4), (cc,
second-countable) (= compact + second countable, R5) and (cc, locally-compact). The library's ZFC
countably compact Lipham spaces (compact ultrafilter topologies) fail first countability and local
compactness at ∞ through a free ultrafilter of neighbourhoods. In a first countable Lipham space
the neighbourhood filters are countably generated, so the ultrafilter mechanism is unavailable,
as with remaining.md B3. Not attempted in this session.

---------------------------------------------------------------------------------------------------

## 7. Lean plan for what is proved (sizes are estimates)

| item | where | size |
|---|---|---|
| R4 sequential + cc + T1 ⇒ seq compact | Theorems/CompactnessVariants.lean (next to line 169) | 40 |
| R6 pointwise: no compact neighbourhood in a T2 biconnected nondegenerate space | next to TinyBundle010.lean:203 | 40 |
| S2 at most one good point (T2 and Urysohn forms) | Theorems/BiconnectedObstructions.lean | 40 |
| N1 countably compact version of `CompactLimits.isPreconnected_iInter` | Theorems/SparseTwin007.lean area | 50 |
| S5 outer base of closed G_δ in regular cc | anywhere | 20 |
| Theorem 4.1 + Corollary 4.2 (as "a cc Urysohn biconnected nondegenerate space has a cc hereditarily disconnected closed set N and x ∈ int N not clopen-separated from N ∖ int N") | Theorems/BiconnectedObstructions.lean | 60 |

Total about 250 lines, all ZFC, all short. Settling KL would need a new proof of unknown size. A
refutation of the chain via KL would add about 30 lines on top of 4.2.

## 8. Next steps (ranked)

1. Settle KL / KL_n (§4.3): try to finish the [0,1] × βω fibre counterexample, or prove KL using
   S5 and countable compactness. If KL_n holds, (cc, normal) is refuted in ZFC.
2. Read Corson (2007.10195) once arxiv.org is reachable: what is (8), and is the ◇ space
   biconnected? If it were countably compact it would answer (cc, regular).
3. Read Lipham, *Large widely-connected spaces*: are the 2^κ widely-connected sets countably
   compact or biconnected? Which ambient (likely a Čech–Stone remainder) is used? This feeds §5.4.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
