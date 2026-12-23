# Referee report on `axioms-3.md`

The proofs were reconstructed by a reader who did not write them. Library declarations were read, not built.
Read in their arXiv versions: Shelah-Steprans, math/0011166, section 2, and math/9308214, section 1; Farah-Shelah,
arXiv:1112.3571, section 4. Other published theorems are cited from memory and marked so. A verdict "after repair" means that the repair given here is a full proof of the step.

## 0. Errors first

1. **Section 2.2, plain T and plain S rows.** "Pair, then one tree, as in 2.1" does not give ~Pa. A new partition of
   [0,1] into aleph1 closed sets could appear in the tree extension: `RemovesQSets.partition` only keeps old ones,
   and d > aleph1, which settled cell 9, fails in cell 11. Repair: collapse 2^aleph1 (section 3.3).
2. **Section 2.2, 11P rows.** Nothing in the note shows that a partition survives the creature posets. GAP, no value.
3. **Section 3 (Theorem E), the dense set D.** It must be set up with finite sets of *named* promises, one common stem
   height, and exact inheritance of low promises. With generated algebras the levels are wrong. Repaired in 2.2.
4. **Section 3, the reduction p<mu>.** The promises at mu must be all promises of level < mu from *all* coordinates
   above mu. The union over the coordinates below mu, as printed in the paper, misses those of level max(Gamma cap mu).
5. **Section 3, the amalgam.** Coordinates in the later blocks must receive all promises of p_j(beta), including those
   whose level is the last coordinate of block j. These occur only at beta, not at any coordinate of block j.
6. **Section 1.1.** The summary claims the obstruction whenever d = aleph1; the proof covers grounds with CH. The
   stronger claim is true: section 5 proves it in ZFC.
7. **Section 1.3 (T1).** The statement that majority voting works only if one pair of Borel functions is right for
   conull many A is false. Section 4 proves triviality from countably many Borel functions on a conull set.
8. **Section 4.** The use of regularity of Sigma^1_2 sets is not confined to the ideal K: the local-to-global lemma
   for Delta^1_2 liftings needs it too. Also "K is nonmeagre" does not give "K is not null" for the measure version.

## 1. Verdicts

| Result | Verdict |
|---|---|
| 2.1 Cell 9 plain T, not Tr | CORRECT |
| 3 Theorem E: not Tr with C, O, ~Co | CORRECT AFTER REPAIR (section 2) |
| 2.2 Cell 11, no Pa: Q T, Q S, power T, power S, plain T, plain S, not Tr | CORRECT AFTER REPAIR (section 3) |
| 2.2 Cell 11P rows | GAP (3.4) |
| Lemma M | CORRECT; a stronger lemma holds (section 4) |
| 1.1 Obstruction (a) | CORRECT for CH grounds; the claim for d = aleph1 CORRECT AFTER REPAIR (section 5) |
| 1.2 Obstruction (b) | CORRECT; its remark on omega2-chains is heuristic |
| 4 The 0-1 law argument | GAP, failure located in section 6 |
| `axioms3-cell9-plain-tree-not-tr` | right model, values and row |
| `axioms3-g2-not-tr` | right model and values, on the repaired proof |

### Cell 9 plain T

Let W be the product of the pair from `exists_ctm_gch_souslinPair`. The iteration keeps W Souslin
(`souslin_iteration_of_step`), so W codes the pair in the final model N. There ~Tr holds by localisation. Forcing with
one tree through `SouslinPairIn.exists_extension` adds no reals, makes 2^aleph1 = c and leaves no uncountable Q-set;
Lemma A keeps ~Tr. The other values: ~Pa from d > aleph1; ~Z and ~O1 from b = aleph1 (O1 implies Hu); ~TC from
t = aleph1 < c. In Lean, the existing theorem only states that some Souslin tree exists: the tree W has to be exported.

## 2. Theorem E in full

### 2.1 Setting

Work over L. The iteration has finite supports and length omega2, with C a club of omega2 on which the generic
sequence is built and other coordinates carrying filling ccc posets chosen by bookkeeping. Coordinates of C used at
stage eta form S_eta, and Q(S_eta) is the poset at eta. A condition of Q(S) has a set a of integers (the stem) of
height k, a function f on the stem, an index alpha in S, and a finite set of promises. Extending the stem past k must
respect A_alpha and the promises for F_alpha.
Let f be the filling family of the ground model. A stage fills (`FillsRel`) if for every uncountable family (xi, p_xi)
of indexed conditions and every k there are n > k, a condition r, and for each v < n a member (xi_v, p_(xi_v)) with
f_(xi_v)(n) = v and r <= p_(xi_v). The indices xi_v are distinct, being separated by the values v.

**Easy stages.** `stageFills_of_fillsRel` treats the free coordinates and `fillsRel_fsIter` the limits. If C cap eta
has a maximum or cofinality omega, choose a countable cofinal C' in it. Every condition extends to one with index in
C'. Conditions with equal (a, f, alpha) are centred, since their promises can be joined, so Q(S_eta) is sigma-centred
and fills (`fillsRel_of_isSigmaCentredIn`). Cofinality above omega1 does not occur below omega2. There remains
cofinality omega1.

### 2.2 The dense set D_alpha

p is in D_alpha if there are k and a finite Gamma = supp(p) cap C with:

- for gamma in Gamma, p|gamma decides the stem, function, index and list of promises of p(gamma); every stem has
  height k; every index is in Gamma or is the least element of C;
- each promise is a P_(zeta+1)-name for a set, with a decided *true* level zeta, in Gamma or least in C;
- **exactness:** for gamma' < gamma in Gamma, the promises of p(gamma) of level < gamma' are exactly the promises of
  p(gamma').

D_alpha is dense, by induction on alpha. Limits are immediate. At a coordinate beta of C, first extend p|beta to decide
the stem, the index, the finitely many names and their levels, and to have these levels in the support. Take
q' <= this in D_beta. For every promise tau of p(beta) of level zeta add tau to each coordinate of q' above zeta;
adding promises with stem and index unchanged always gives an extension. Give coordinate beta all promises of q'.
Finally raise the stem at beta to the common height, using F at the predecessor index. Free coordinates change nothing.
Let p^+ be p with each index raised to its predecessor in Gamma. Then p^+ <= p: by exactness the promises of p(gamma)
are obeyed at every coordinate between the old index and gamma above their level, so Lemma 1 applies.

**Lemma 1 (chains).** Let mu < gamma_1 < ... < gamma_m be coordinates of a condition, each index being the
predecessor. If B has level <= delta and belongs to the promises at every epsilon in (delta, gamma], then the condition
forces that A_gamma minus k is contained in A_delta and that F_gamma and F_delta agree on B past k.
Proof: induction on the number of coordinates in (delta, gamma]; one step is the definition of the order. QED

**Reduction.** For mu in C below beta, p<mu> is p|mu together with, at mu, the stem {k}, index max(Gamma cap mu), and
*all* promises of level < mu occurring at coordinates of p above mu. It is a condition of P_(mu+1).

### 2.3 The step of cofinality omega1

Let alpha = beta+1 with beta in C a limit of C of cofinality omega1, and let (xi, p_xi) be uncountably many
conditions. Extend them into D_alpha with beta in every support. Thin out so that (a, f) at beta and k are the same,
the supports are a Delta-system of sets of one size, and the i-th elements are nondecreasing in xi. Let mu in C cap beta
be above the root part below beta and above every supremum below beta of i-th elements, and in no support. After a
further thinning the sets supp(p_xi) cap (mu, beta) are blocks: each is entirely below the later ones. The coordinates
below mu need not lie in the root, which does no harm, since everything up to mu is left to the induction hypothesis.

By induction P_(mu+1) satisfies FillsRel. Apply it to the uncountable family (xi, p_xi<mu>^+). This gives n, r in
P_(mu+1) and n members; list these as p_0, ..., p_(n-1) in the order of their blocks.

Define q as follows.
- q|(mu+1) = r.
- At a free coordinate of block i: p_i's value.
- At gamma in C in block i: the stem of p_i(gamma); as index the predecessor of gamma in {mu} union all block
  coordinates in C; as promises those of p_i(gamma), **all** promises of p_j(beta) for j < i, and all promises of
  level < mu of every p_j(beta).
- At beta: the common stem, as index the last block coordinate, and the union of all promises of the p_j(beta).

Each promise is of level below the coordinate where it is put, and the values are names of the right kind.

**Claim.** q <= p_i^+ for each i, hence q <= p_i. Up to mu this is the choice of r. Let gamma be a C-coordinate of
block i. If it is not the first of the block, its index is the one in p_i^+ and promises were only added. If it is the
first, its index in p_i^+ is nu = max(Gamma_i cap mu), and its promises in p_i have level < mu. They are promises at
every coordinate of the blocks before i, and at mu in p_i<mu>. Lemma 1 along the chain from gamma to mu, followed by
r <= p_i<mu>^+ from mu to nu, gives what the index nu demands. At beta the index in p_i^+ is the last C-coordinate
delta of block i, and a promise B of p_i(beta) has level at most delta. It is a promise at beta and at every coordinate
of the later blocks, so Lemma 1 on (delta, beta] gives what is needed. This is where B of level exactly delta matters:
it is not a promise at delta or at any other coordinate of block i. If block i has no C-coordinate, delta is replaced
by nu and the argument passes through mu as before. Free coordinates are unchanged. QED

So the chosen p_i have the common extension q, which is what FillsRel asks. The finite n is handled directly: no
induction amalgamating two at a time is used, and none would do, since the bound n must be kept.

### 2.4 Consequences

- The iteration fills, and the first poset has `Recurs`; so MA(aleph1) fails (`not_martinAxiomAleph1In`).
- Sigma-centred posets of size aleph1 fill and are all treated: t > aleph1, 2^aleph1 = c = aleph2, hence C, TC, BE, C2.
- A Souslin tree fills (`fillsRel_souslinTree`); every one is treated by an uncountable branch, so O holds.
- With B_eta = P(N) cap V^(P_(eta+1)) the generic sequence defines an automorphism: it is defined on all of P(N), and
  it is nowhere trivial, because for a candidate psi the generic part gives Z with psi[Z] disjoint from F[Z].
- ~OC from `trivial_autohomeo_of_oca`; ~PF and ~CT from BE and ~Tr as in the note.
- CH holds at every intermediate stage, so |Q(S_eta)| = aleph1 and the posets have copies on omega1.

## 3. The rows of cell 11 without a partition

### 3.1 Q T and Q S

Take M with CH and the pair. `exists_params hCH` and `exists_splittingPoset (treeFacts D)` give a splitting poset F.
Iterate `F.withSplitting hb T` with T the iterands of `promiseSpec`. The latter form one definable poset which treats
all partitions, so no further bookkeeping is needed.

- Properness and pic: `SplittingPoset.isPicIn`, `supplies_promise_isPicIn`.
- d = aleph1: `SplittingPoset.bounding` and `supplies_promise_givesBounding`. So s = b = d = cov(M) = aleph1.
- non(M) > aleph1: the splitting stages with task empty make the old reals meagre.
- ~Pa: the promise stages are cofinal (`PromiseStages.of_eq`); use `PromiseStages.avoiding` and
  `not_closedPartitionIn_of_avoiding`.
- An uncountable Q-set: `IsLocalizing.splits`; then X by `last_model_of_not_ch`.
- ~Tr: splitting stages localise by hypothesis; promise stages do by `FinitelyDecisive.slalom` with
  `localizesIn_of_slalom`. `localizesIn_iteration` treats the iteration, and one-bound localisation yields a
  nontrivial homeomorphism (`JointProfiles/OneBound.lean`).
- Row T: W is kept by F (`souslin`) and by finitely decisive posets. Row S: replace T by its version with trees;
  `supplies_tree_slalom` gives localisation there.

One Lean obligation remains here: `IsLocalizing.small` for `promiseSpec`, whose pool `condN` consists of all names.
Mathematically nice names suffice: under CH the poset has size at most 2^aleph1 = aleph2 and the usual count applies.
For Lean use a coded copy with nice names, as `wideBounded` does for wide trees.

### 3.2 Power T and power S

Start from CH, diamond and 2^aleph1 = aleph3 (`exists_ctm_ch_large_power`). Use constant bookkeeping: the task {empty}
cofinally often, the promise poset cofinally often, and no Q-set tasks. The proofs of 3.1 other than the Q-set apply.
For S add the poset R of countable antichains with promises cofinally often, as in `realised_souslinFree`. It is totally
proper, so adds no reals, and localises trivially (`slalom_of_totallyProper`). Localisation is then proved for the
whole mixture at once.

### 3.3 Plain T and plain S

The power models have no uncountable Q-set, because 2^aleph1 > c. Collapse 2^aleph1 to aleph2 with the poset of partial
functions of size at most aleph1. It is <omega2-closed, so it adds no omega1-sequences of old elements. Reals, trees on
omega1, partitions of [0,1] into aleph1 closed sets, and sets of aleph1 reals with the codes of their relative
F_sigma-sets are therefore the same as before. So ~Pa, the trees (or O), E and the invariants are unchanged, ~Tr remains
by Lemma A, and now 2^aleph1 = c = aleph2. The library has this step (`Forcing/PowerCollapse`). For plain T this
replaces the pair of trees altogether.

### 3.4 11P

For Pa one would keep a ground partition of [0,1] into aleph1 closed sets. This asks that every new point lie in one
of the reinterpreted sets. For wide trees and finitely decisive iterands the library proves such statements
(`preservesLines`, the `PartitionTight` files) by a fusion which also controls labels. No such statement exists for the
creature posets, and localisation does not imply it. Also the promise stages must be left out. So 11P has no value.

### 3.5 Values

For the six rows: ~BN, D, ~Hu, ~Me, ~R, M, ~C, ~Co, ~Pa, C2, ~TC, ~Tr, ~OC, ~PF, and ~O1 since O1 implies Hu. In addition
X, E, ~O (power T); X, E, O (power S); ~X, E, ~O (plain T); ~X, E, O (plain S); ~X, ~E, ~O (Q T); ~X, ~E, O (Q S).
The yaml has no entries for them; they may be added as paper proofs with this section as source.

## 4. Lemma M and a stronger form

Lemma M is correct. G cap (G Delta C) is conull; the sets where the two sides differ beyond n decrease to a null set, so
from some n on the majority vote is right; Borelness is measurability of the measure of sections. The proof does use
section measures, so "Fubini-free" is a misnomer.

**Lemma M'.** Let Phi be an automorphism of P(N)/fin, phi_n (n in N) Borel functions and G a conull set such that for
each A in G some phi_n(A) represents Phi(A). Then Phi is trivial.

*Proof.* Fix C and a representative Phi(C). The set H_nm = {A : phi_n(A) Delta phi_m(A Delta C) =* Phi(C)} is Borel, and
the countably many H_nm cover the conull set G cap (G Delta C). One of them has positive measure, so by Lebesgue density
there is a basic clopen set [s] in which it has relative measure > 3/4. For A in H_nm let e(A) bound the finite error.
For large j the set {A in H_nm : e(A) <= j} has relative measure > 1/2 in [s], so for k > j the integer k is in Phi(C)
iff the relative measure in [s] of {A : k in phi_n(A) Delta phi_m(A Delta C)} is > 1/2. Therefore
theta_(n,m,s)(C) = {k : mu_s{A : k in phi_n(A) Delta phi_m(A Delta C)} > 1/2} represents Phi(C). Each theta_(n,m,s) is
Borel, there are countably many, and they represent Phi at *every* C. By Velickovic's theorem (quoted as Lemma 1.1 in
Shelah-Steprans, "Somewhere trivial autohomeomorphisms", 1994) Phi is trivial. QED

This does not decide Tr in the random models: no countable Borel lifting on a conull set is known to exist there.
Library: `mem_Jsigma_of_baireMeasurable` turns the theta's into countably many continuous functions, and
`mem_Jcont_of_Jsigma_partition` gives a continuous lifting on almost every piece of each partition. I found no
declaration which passes from there to the whole of N; that last part of Velickovic's theorem is cited, not in Lean.

## 5. The obstructions for the random models

### 5.1 If d = aleph1 then omega^omega-coherence fails

The proof in the note is correct over a ground with CH. In general the following can be applied in the model itself.

**Lemma H (ZFC).** Let (D_a : a < omega1) be subsets of a countable set, D_a almost contained in D_b with D_b minus D_a
infinite for a < b. There are coherent h_a : D_a -> 2 such that no function agrees with every h_a up to a finite set, in
the universe or in any extension with the same omega1.

*Proof.* Identify the countable set with N, and let A_a, B_a be the sets where h_a is 1, 0. Keep, besides coherence,
(H): {b < a : A_b cap B_a is contained in n} is finite for each n; (I): A_a minus D_c is infinite for c < a.
*Successor a+1:* transfer h_a up to a finite set and give value 1 to an infinite, co-infinite part of the new points.
(H) persists since only finitely many points of B_a are lost, and there is only one new index.
*Limit a, a_j increasing to a, a_0 = 0:* let h' on D_a agree with each h_(a_j) up to a finite set. Let B' be its zero set and
I_n = {b < a : A_b cap B' contained in n}. By (H) below a, I_n cap c is finite for each c < a. For b in [a_j, a_(j+1))
put j(b) = j, and let T be the set of b with b in I_(j(b)). Then T cap a_i is finite for each i. For b in T with
j(b) >= 1 choose distinct points x_b >= j(b) in A_b cap D_a outside the union of the D_(a_i), i < j(b); this is possible
by (I), as that union is almost contained in D_(a_(j(b)-1)) and a_(j(b)-1) < b. Let h_a be h' with the values at all x_b changed to 0. In D_(a_i) only x_b with
j(b) <= i can lie, finitely many, so coherence remains. (I) follows from
coherence and (I) at the later a_i. For (H) let A_b cap B_a be contained in n. If b in T then
x_b < n, so j(b) < n and b in T cap a_n, a finite set (with finitely many b of j(b) = 0). If b is not in T, then A_b cap B'
is not contained in j(b), so j(b) < n, and b in I_n cap a_n, a finite set.
*No filler:* if h agrees with each h_b up to a finite set, there are n and uncountably many b such that h agrees with
h_b outside n. Take such a b with infinitely many such c below it. Then A_c cap B_b is contained in n for all of them,
against (H). QED

If d = aleph1 there is a scale (f_a : a < omega1), increasing modulo finite with infinite gaps. Apply Lemma H to
D_a = {(n,m) : m <= f_a(n)}. The resulting family extends to a coherent family indexed by all of omega^omega, and it has no
filler. So the coherence principle fails in every model of d = aleph1, among them the random models over a ground with
d = aleph1.

### 5.2 Obstruction (b)

Correct. For aleph1 pieces of data in V[G|T] with T of size aleph1, the coordinates outside T give a set on which each
guess is wrong with probability at least 1/2 at infinitely many independent places; by Borel-Cantelli over V[G|T] it is
wrong infinitely often almost surely. The consequences drawn for omega1-chains, bowties, P-points and slaloms follow. The
sentence on omega2-chains is a heuristic and should be marked so.

## 6. The 0-1 law argument for Tr with d = aleph1

*What is correct.* K is a Sigma^1_2 ideal containing the finite sets and nonmeagre. If K has the Baire property, then
omega is in K by the 0-1 law, and Phi has a continuous lifting. The uniformisation of Pi^1_2 relations and the Baire
property of Pi^1_2 sets are then not needed for this step.

*Where it fails.*
1. The hypothesis that Phi is locally topologically trivial is itself obtained from the lemma that a Delta^1_2
   homomorphism has a continuous lifting, and the proof of that lemma uses the Baire property of all Sigma^1_2 sets. So
   regularity of the single set K is not enough.
2. Over L the category version is impossible: the iteration is omega^omega-bounding, so no real is Cohen over L, and
   even Delta^1_2 sets without the Baire property exist.
3. The measure version over L fails as well at the level Sigma^1_2. By the theorem of Raisonnier and Stern (cited from memory),
   measurability of all Sigma^1_2 sets implies the Baire property of all Sigma^1_2 sets, which was just refuted. (This
   proves the statement marked GUESS in the log.) The random reals of the iteration give Delta^1_2 measurability only,
   and K is Sigma^1_2.
4. The measure version needs K to be non-null. It is only known to be nonmeagre, and there are nonmeagre ideals which
   are null (Talagrand, cited from memory).

*From an inaccessible.* If omega1 is inaccessible to reals in the stages used, all Sigma^1_2 sets have the Baire property
and the argument goes through. That this property survives the iteration is not proved. Properness and size aleph1 of the
iterands do not suffice: almost disjoint coding is ccc and can code a set making omega1 = omega1^L[b]. One has to
show that each real of the extension is generic over some L[b], b a ground real, for a poset countable in V; this uses
the definability of the iterands. Verdict: GAP, no value.

## 7. Order of lemmas for Lean

*Cell 9 plain T.* (1) Restate `exists_ctm_splitting_souslin` so that it exports the Souslin tree W of
`exists_ctm_gch_souslinPair`. (2) `SouslinPairIn.exists_extension`, `realised_of_pair`. (3) Lemma A: a poset adding no
reals keeps a nontrivial automorphism. (4) ~Tr in the first model from `IsLocalizing.oneBoundLocalizationIn`.

*Cell 11 without Pa.* (1) A nice-name copy of `promiseSpec` with `IsLocalizing.small`. (2) `SuppliesSlalom` for it from
`FinitelyDecisive.slalom`; `localizesIn_of_slalom`; `localizesIn_iteration`. (3) Bounding for the mixture. (4) non(M).
(5) `PromiseStages.of_eq`, `.avoiding`, `not_closedPartitionIn_of_avoiding`. (6) Q T, Q S with
`IsLocalizing.splits`. (7) Power rows with constant bookkeeping, `realised_of_power`; the poset R by
`slalom_of_totallyProper`. (8) Plain rows by `Forcing/PowerCollapse` and Lemma A.

*Theorem E.* (1) Q(S) with finite sets of named promises; its order; Lemma 1. (2) sigma-centred for countable cofinality;
`fillsRel_of_isSigmaCentredIn`. (3) D_alpha dense; p^+; p<mu>. (4) The n-block amalgam, in place of
`fsIter_exists_common`. (5) Filling by strong induction. The hypothesis `hs` of `fillsRel_fsIter` carries no induction
hypothesis, but the step needs filling at mu+1 for mu < beta; so restate it, using `fillsRel_succ` and `fillsRel_limit`,
which already have the right form. (6) `exists_book`, `not_martinAxiomAleph1In`, `fillsRel_souslinTree`. (7) The
automorphism: well defined, onto, nowhere trivial.

*Independent lemmas.* Lemma H (pure combinatorics); Lemma M' (section measures, Lebesgue density,
`mem_Jsigma_of_baireMeasurable`, then the global part of Velickovic's theorem, `exists_perm_of_addMap`).

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
