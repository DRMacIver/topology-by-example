# Running an iteration of L over L[H]: what survives when 2^aleph1 becomes large

Question: a plain model K = L[G] is finished. Force first over L with Q = Add(omega1, kappa) (countable partial functions kappa x omega1 -> 2), then
with the *same* poset P, computed in L. What is true in N = L[H][G]? Seed: `property-I-check-6.md` section 4.

Labels as in the brief. Everything below marked PROVED HERE has been read only by its author. Nothing was compiled.

## 0. Limits first

1. **The target always has a Souslin tree** (Theorem 1 (P6)): Q adds one, and P cannot kill it. So the method gives only the rows *power T*. It never settles a *power S* row.
2. **Properness of P in L is not enough** (Section 2): there is a proper P in L which collapses omega1 over L[H]. The theorem needs iterands of size at most aleph1, or the ccc.
   The poset R of the notes (all Souslin trees killed, no new reals) is not covered as far as I can see, because its conditions contain promises about uncountable sets. So sources of type "/R" are not covered.
3. **At level paper none of the empty places of the fourteen properties is settled.** In the places where a power T row has no value, the plain, Q and MA rows of the
   same cell either have no value or have a positive value of A or B, and these positive values do not transfer.
   At level Lean, two values of the fourteen properties would be new: ~Tr in cell 9 and ~Al in cell 6B (which already has a model of Al).
   The gain is mainly in the principles (Section 4), and in having many values *at once* in one model.
4. The statement ~Pa is not known to transfer. So in cells 11 and 12 the row itself is not guaranteed (3.4).

## 1. The theorem

V0 is a model of CH, Q = Add(omega1, kappa) in V0, H is Q-generic, W = V0[H]. Let P in V0 be one of:

* **(a)** a ccc poset of any size (so all finite-support iterations of ccc posets, measure algebras, and the iterations for MA(aleph1) and for Q-sets by ccc posets);
* **(b)** the countable-support iteration, of length at most omega2, of iterands which are forced to be proper and to have size at most aleph1. They need not be definable;
* **(c)** P0 * C with P0 as in (b) and C forced over V0 to be ccc (for example random reals after a Laver iteration).

G is P-generic over W, K = V0[G], N = W[G], and kappa is a cardinal above the continuum of K.

**Theorem 1 (PROVED HERE).**
* (P1) V0, K, N have the same omega1, and N has the same cardinals from aleph2 on as V0.
* (P2) Every omega-sequence in N of members of K is in K. In particular N and K have the same reals, the same Borel codes, and the same continuum.
* (P3) *Covering.* If Z is in K, and F in N is a subset of Z with |F| <= lambda, lambda >= aleph1, then F is in some C in K with C a subset of Z and |C| <= lambda.
* (P4) *Finite character.* Let Z and Phi, a set of finite subsets of Z, be in K. If N has an uncountable H0, a subset of Z, with all finite subsets in Phi, then K has one.
* (P5) 2^aleph1 > c in N. So N has no uncountable Q-set, MA(aleph1) fails, and t = aleph1.
* (P6) N has a Souslin tree.

(P5) is clear from (P1), (P2): there are kappa different subsets of omega1, and MA(aleph1), t > aleph1 or an uncountable Q-set would each give 2^aleph1 = c.
Q is countably closed and, by CH, aleph2-Knaster. So a poset of V0 with the aleph2-chain condition keeps it in W. The posets (b) have it by CH (Shelah; PUBLISHED, not read here), so (P1) from aleph2 on
and (P3) follow: a set of lambda names in W is covered by a set of lambda names in V0.

### 1.1 Case (a)

(P2): `property-I-check-6.md` section 4. The poset P stays ccc in W, so a name for an omega-sequence is a countable set, and Q adds no countable subsets of V0.
(P4): let (q0,p0) force that Ḣ is such a set. Choose in V0 a descending sequence q_i and conditions p_i <= p0, i < omega1, and names z_i for members of Z, with (q_i,p_i) forcing
z_i in Ḣ and different from the earlier z_j. Countable limits exist in Q. As P is ccc in V0, some p <= p0 forces that p_i is in G for uncountably many i. Let H* be the set of these z_i. It is in K. Given finitely many of
them, one condition (q_i,p) with p in G forces them all into Ḣ, hence forces their set into Phi. This speaks only about K, so it is true there. QED

### 1.2 Case (b): the chain argument

**Lemma 2 (PROVED HERE).** In V0 let P' be proper with a dense set {p_j : j < omega1}, and let (D_n), n < omega, be Q-names of dense sets. Then for each (r0,p0) there are r <= r0, p <= p0 and a countable E in V0
such that r decides every "e in D_n", e in E, and p forces (over V0 and over W) that G meets each {e in E : r forces e in D_n}.

*Proof.* Build in V0 a descending r_i, i < omega1, such that for all n and j < i some e <= p_j is forced by r_i into D_n. Each step has countably many tasks, and Q is countably closed. Let D*_n = {e : some r_i forces e in D_n}. This set is
in V0 and is dense. Take a countable elementary submodel M containing the sequence, delta = M n omega1, and p <= p0 which is (M,P')-generic. Then p forces that G meets D*_n n M, and by elementarity an
e in D*_n n M is decided by an r_i with i < delta. Put r = r_delta, E = the union of D*_n n M. "p forces that G meets a given set of V0" is absolute between V0 and W. QED

It is not claimed that P' is proper in W. Only what follows is used.

*(P1), (P2) in case (b).* Let P_alpha, alpha < omega2, be the initial stages. By CH each has a dense set of size aleph1 (use hereditarily countable names; the iterands may be taken on subsets of omega1). In W antichains of P have size at most aleph1 and supports are countable, so
a name in W for an omega-sequence of members of K consists, up to equivalence, of countably many maximal antichains of one P_alpha, with a P-name in V0 for the value at each condition. Apply Lemma 2 to P_alpha, letting r decide the values also. Then the sequence is read from G and
a countable function in V0. So it is in K. A collapse of omega1 would be such a sequence.

*(P4) in case (b).* An uncountable H0, taken of size aleph1, has a P_alpha-name in W with values P-names in V0. In V0 build r_i so that for all j < i some e <= p_j and some z satisfy: (r_i,e) forces z in Ḣ and z different from the names chosen before. Let H* in K be the set of all chosen z with e in G. For each i
the conditions e chosen after stage i are dense, so G contains one: H* is uncountable. No properness is used here. Finite subsets of H* are in Phi as in 1.1.

### 1.3 Case (c)

By (P4) for P0, C stays ccc in W[G0]: an uncountable antichain has finite character. So names of omega-sequences are countable sequences over K0 = V0[G0], hence in K0: (P2). For (P4): in W[G0] choose uncountably many pairs (c_i,z_i) with c_i forcing z_i in Ḣ and z_i different from the earlier ones.
Finite sets of pairs have the property, expressed in K0, "each common lower bound of the c_i forces that the z_i are different and form a member of Phi". By (P4) for P0 there is an uncountable set of pairs with this property in K0. Since C is ccc in K0, some c forces that uncountably many c_i are in the generic filter.

### 1.4 The Souslin tree (P6)

Let S be the poset of countable normal trees of successor height, ordered by end-extension. It is countably closed, atomless, and of size aleph1 by CH. So Q is equivalent to Q x S. Let T be the tree added by S.

*Fact.* S * T has a countably closed dense subset (pairs (s,t), t on the top level of s). So forcing with T over W gives an extension of V0 by a countably closed poset with the aleph2-chain condition, and (P1)-(P4) hold for it too (their proofs use only this about Q).

*(a).* P is ccc in W[b] for each branch b generic for T, and T is ccc in W. So T x P is ccc in W, and T is Souslin in N.

*(b).* Let A be a name, in P_alpha, for a maximal antichain of T, and U for the set of nodes above members of A. Use pairs (s,beta) where beta(t) is a node of the top level of s above t, for each t in s; in an extension beta(t) moves up. Build in V0
a descending sequence (r_i,s_i,beta_i), i < omega1, such that for all j < i and t in s_j some e <= p_j is forced by (r_i,s_i) to force beta_i(t) in U. At a limit the top level consists of the limits of the beta_i(t). Let T* be the union, and D*_t
the set of e for which some (r_i,s_i) forces that e forces beta_i(t) in U. It is dense for t in T*. Take M, delta and p <= p0 as in Lemma 2. Then (r_delta,s_delta) forces that p forces: every node of level delta of T is above a member of A. So A is countable.

*(c).* T is Souslin in W[G0] by (b). By the Fact and 1.3, C is ccc in W[b][G0] = W[G0][b] for every generic b. So T forces C to be ccc, T x C is ccc in W[G0], and C keeps T Souslin. QED

This tree is the reason for limit 1. It is there even if P kills all Souslin trees of V0, as an iteration for MA(aleph1) does.

## 2. Is a proper P of L proper over L[H]? No

**Proposition 3 (PROVED HERE, from a lemma known from the literature).** In L there is a proper poset P, of size aleph2, which collapses omega1 over L[H].

*Proof.* Let T = the tree of countable binary sequences of L. Let P = Add(omega,1) * Col(omega1,omega2) * Sp. After the first two steps each cofinal branch of T is in L (Baumgartner's lemma: a Cohen real followed by countably closed forcing adds no uncountable branch to a tree
of the ground model; PUBLISHED, quoted from memory). So they can be listed as b_a, a < omega1. Let e_a be b_a without the earlier branches, a final segment of b_a. The sets e_a are a partition of T. Let T0 be the set of their least members. An uncountable chain of T0 would give a branch b_a which
meets e_g only for g <= a, so it would contain countably many least members. So T0 has no uncountable chain, and the usual poset Sp of finite specialising functions is ccc. All three steps are proper.
Over L[H] there is a new cofinal branch b of T. By mutual genericity b is not in L[G], so it is none of the b_a. If omega1 is preserved, b n b_a is countable for each a. The least members of the e_a which meet b are in b, so if b n T0 were countable, b would be covered by countably many countable sets. Hence b n T0
is an uncountable chain, on which the specialising function is injective into omega: contradiction. QED

P forces with size aleph2 and collapses aleph2, and all three iterands are ccc or countably closed at their stage. So the bound aleph1 for the size of the iterands in case (b) cannot simply be dropped.

What can be said beyond size aleph1:
* *Definable iterands.* If each iterand is given by a definition over the hereditarily countable sets which ZFC proves proper (Mathias, Laver, Miller, Sacks, random, Cohen, ...), then L and L[H] have the same hereditarily countable sets, and by induction the iterations computed in L and in L[H], with hereditarily countable names,
  are the same. This is "Raising the power of aleph1" in `universe-combinations.md`. Such iterands have size aleph1 under CH, so it is also a case of (b).
* *Proper with the aleph2-chain condition, or with pic, and of size aleph2* (as R): not decided here. The proof of Lemma 2 needs a list of a dense set in length omega1. One may instead use the definition of R in L[H], as the notes do. This is a different iteration, and only so can a power S row arise.

**Difference from the old method.** The old method runs a definition over L[H], and fails when every subset of omega1 has to be treated. Here P treats only the subsets known to L. So iterations for MA(aleph1), for t > aleph1 and for Q-sets can be used as sources.
They then give a row *power T of the same cell*: the aleph1-values of s, b, d, cov(M), non(M) are unchanged, and the special feature (MA, t > aleph1, the Q-set) is lost.

## 3. Which statements transfer

### 3.1 The classes (PROVED HERE, by (P1)-(P4))

* **(I) Unchanged, both values.** The least size of a family F such that each real is related to a member of F, for a relation between reals in K. (If F in N works, so does a cover C in K.) So s, r, b, d, the invariants of measure and category, c, and the comparison of each with aleph1 or with c.
  Also "aleph1 slaloms of a given kind catch all functions", since a larger family catches more.
* **(II) From K to N: a witness tested by countable objects.** An object of K whose defining property quantifies over reals, countable sequences of its members, and its members.
* **(III) From K to N: a witness with no uncountable set of finite character**, such as an uncountable antichain, a homogeneous set for a colouring, a discrete subspace, or a left- or right-separated subspace (use pairs of a point and a basic neighbourhood). So ccc, countable spread, hereditarily separable and hereditarily Lindelof
  spaces of K stay so in N, with the topology generated by the old one. Also "no small subfamily of the object is enough": use (P3).
* **(IV) Not covered.** "For all sets of reals", "for all subsets of omega1", "for all clubs", "for all functions omega1 -> omega1", "for all spaces" of size or weight aleph1 or more: N has new ones, kappa many. Also a compactum of K need not stay compact, and a normal space need not stay normal.

### 3.2 The fourteen properties

| | value which transfers from K to N | reason |
|---|---|---|
| Mp | ~Mp | (II): the witness is two sets of reals of K. By the Lindelof property covers may be taken countable and basic, so being Menger speaks of reals |
| Al | ~Al | (II): for a space X of K with the old topology as base, convergence of sequences and the properties alpha_1, alpha_2 speak of countable sequences in X |
| Tr | ~Tr | (II): an automorphism of P(omega)/fin of K is one in N. A trivialisation is a real |
| I | ~I when it comes from s < c, s < aleph_omega (SL) | (I). In general ~I needs a compactum which stays Efimov |
| A | ~A when the witness is the one-point compactification of a locally countable, locally compact, countably compact, noncompact, hereditarily separable space | the compact open sets are countable and stay compact by (P2), hereditary separability is (III). The general ~A is (IV) |
| L, K, N | no transfer needed | ~L, ~K are forced in all power T rows. For ~N see below |
| T, J, V | no transfer needed | T, J, ~V are forced by 2^aleph1 > c |
| B, Hp, F and their negations | none | (IV): complete normality, normality |
| Mp, Al, Tr, A, I, N (positive) | none | (IV): new sets of reals, spaces, automorphisms, compacta |

~N in the power T rows comes at level paper from the rule "X, ~O => ~N" (`perfect-normality-10.md`, not yet marked checked), so no transfer is needed. The positive values of Hp and F in Q rows cannot occur, and the negative ones there come from the Q-set,
which is lost.

### 3.3 The principles

| transfers | principles |
|---|---|
| both values, (I) | MR, BL, LB, SP = CN, BE, NE, C2, SL (cofinal families of countable sets: (P2), (P3)) |
| the positive value, (II) or (III) | TT (hence TF), SU, MF, SO, CD (for density take uncountably many triples (y,a,n) with N(a,n) missing all the y) |
| the negative value, (II) or (III) | NP (a strong P-point stays one, by (P3)), NB (a tower of length omega2 stays one), MG, MB, SH, HS, OC, O1 (countable covers by homogeneous sets may be taken closed; uncountable homogeneous sets are (III)) |
| fixed by the row power T | ~MA, ~PF, ~TC, ~Dia, ~DS, ~FM, ~CT, LC, LP, SO, SR, ~UT, ~NM, ~SC, and at level paper ~SZ |
| not by this theorem | UL, UC, WS, GK, SE, Fp, DP, LS, EG, FG, IP, IS, NT, NS, DL, KC, OZ, SA, and the values opposite to those above |

The last line consists of statements about all subsets of omega1 (UL, UC, WS, GK, SE), guessing (DP, EG, FG), stationary sets, clubs or functions on omega1 (IS, NT, NS, DL, IP), or all compacta. For TF itself, whose definition quantifies over all subfamilies, use TT.

### 3.4 The thirteen values of the row

s, b, d, cov(M), non(M): unchanged. BN, X, C, E, Co, O: as in the row power T. Two need care.
* **Pa.** If K has a partition into aleph1 closed sets, so has N. If d > aleph1, Pa fails in both. In cells 11 and 12 (d = aleph1 and ~Pa) N might have a new partition. (P4) gives a disjoint family in K, but not that it covers all reals of K. **Not proved.** For definable iterands the old method applies.
* **Borel's conjecture** (2B against 2, 6B against 6). If it fails in K it fails in N. If it holds in K, N might have a new strong measure zero set. For Laver and Mathias iterations it holds in N because W satisfies CH and the iteration is the same. For the others in 2B and 6B this must be checked. If cov(M) > aleph1 it fails in both.

## 4. The rows without a value

Source: `tools/universe_rows.py` (loaded by a script that prints each row), 23 December 2026, with the value files as they were then. "Allowed" below was checked first: a value is allowed if no rule recorded for the row forces the opposite.
Hypothesis of Theorem 1 for the sources: I read their descriptions in the data files and the notes, **not** the constructions. Each source has to be checked for "over CH, ccc or iterands of size aleph1" before its value is recorded.

### 4.1 The fourteen properties, level paper

| Row | no value | allowed? | settled by transfer? |
|---|---|---|---|
| 1, 5, 7, 8, 9, 10, 11P, 12P power T | none | | |
| 2 power T | A B I Hp F Mp Al Tr | all allowed | no: no model of any row of cell 2 is known |
| 2B power T | A B I | all allowed | no. Plain T has only a model of B (from a Mahlo cardinal), and B is (IV) |
| 3, 11, 12 power T | A B | all allowed | no. The sources are plain S models of A and B; (IV), and they use R |
| 4 power T | A B I | all allowed | no, as in row 3. No source has a value of I |
| 6 power T | Tr | both allowed | no: no source of cell 6 has a value of Tr. A plain T or S model of ~Tr would do |
| 6B power T | B | both allowed | no: no source has a value of B |
| power S: 1, 2B, 3, 4 (L A B I); 5, 6B, 7, 11, 11P (L A B); 8, 10, 12, 12P (A B); 6 (Tr); 2 (all but T, J, V) | as listed | all allowed (in 8, 10, 12, 12P and in row 6 L has a value already) | **no**, by (P6) |

One-sided places (one value has a model, the other is allowed): no further value of the fourteen properties comes from a source by 3.2 at level paper.

### 4.2 The fourteen properties, level Lean

Empty in power T rows: N in all rows but 10, 12, 12P; A, B in 1, 2, 2B, 3, 4, 6B, 11, 12; B in 10, 12P; I in 2, 2B, 3, 4; Hp, F in 1, 2, 6; Mp in 2; Al in 2, 5, 6; Tr in 1, 2, 3, 5, 6, 7, 8, 9, 11P. All these are allowed. Transfer would settle, once the sources are checked:

* **~Tr, cell 9 power T**, from `exists_splitting_tree_localization` (plain T) or `realised_qSet_splitting_localization` (Q T), through LB. The source is an iteration of splitting posets and Miller forcing followed by forcing with a Souslin tree, so case (c) if the splitting posets have size aleph1. New in Lean; at level paper the row has both values already.
* **~Al, cell 6B power T**, from `realised_qSet_measured_not_hitting` (Q T). The row has a Lean model of Al, so both values would be known. Condition: Borel's conjecture in N (3.4).

Nothing else among the fourteen. In particular Hp and F in cell 1 have plain Lean models (`realised_all_large_separation`), but through ~UC and SE, which are (IV). There the old method is the right one: run the iteration of definable posets over L[H] and prove SE and ~UC again.
Power S rows: none, by (P6).

### 4.3 The principles, level paper: power T values which the transfer gives

All are allowed, and none is recorded in the power T row at present.

| Cell | from plain, Q, t or MA models |
|---|---|
| 1 | ~NP, ~NB, SU, TT (from `realised_all_large`); SL with ~C2 (`exists_holds_all_large_splittingNumberSmall`); ~MB (model 6b) |
| 3 | MF (`tr-cell3-plain-tree`) |
| 5, 10, 11P, 12P | TT (`hechler-`, `short-random-`, `short-hechler-random-`, `short-hechler-over-sigma-centred-...`) |
| 6 | TT (`realised_random_bounding`); ~C2 (`random-large-6-plain-T`) |
| 6B | ~MG, ~MB (`laver_plus_random`, case (c); its Borel conjecture must be checked in N); ~HS (`realised_qSet_measured_not_hitting`) |
| 7 | TT (`random-iteration-over-sigma-centred-7-plain-T`) |
| 8 | TT (`cohen-over-sigma-centred`); ~C2 (model 3) |
| 9 | TT (`random-over-cohen-over-sigma-centred`); LB (`exists_splitting_tree_localization`); ~C2 (`random-large-9-plain-T`) |
| 10 | also ~MG (`blass_shelah_aleph1`, if its iterands have size aleph1) |
| 11 | ~C2 (`random-large-11-plain-T`), only if ~Pa is checked in N |
| 7, 8 | CD has plain S models (`realised_narrow_noTree_compactDenseSystem`, `realised_cohen_noTree_compactDenseSystem`). They use R, so Theorem 1 does not apply |

For the rows with ~C2 the old method also works if the iteration is by definable ccc posets.

### 4.4 The principles, level Lean

Cell 1: ~NP, ~NB, ~OC, ~O1, ~MB (sources 6b, 4), ~BL, ~LB (8a), SL with ~C2. Cell 6B: ~HS, ~SH (condition as in 4.2). Cell 9: LB. The use of t > aleph1 and MA models as sources for a power row is specific to the new method.

## 5. What would be worth formalising

1. Case (a) is enough for the cell 1 values with a ccc source, and is short: ccc in L[H], names are countable, (P3), (P4). The worker on property I has (P1)-(P3) and the tree already in hand.
2. One theorem per class in the form "K and N have the same omega-sequences of members of K, and aleph1-covering" (3.1 (I), (II)) would give all values of 4.4 except ~OC and ~O1, which need (P4).
3. Case (b) is needed for ~Tr in cell 9 and ~Al in cell 6B if the sources are countable-support iterations. Lemma 2 needs no preservation theorem, only properness of the stages in L, their dense sets of size aleph1, and the aleph2-chain condition.

Open here: ~Pa in cells 11 and 12; aleph2-sized iterands with pic; whether some countably closed forcing can enlarge 2^aleph1 without leaving a Souslin tree after P. I did not search the literature for any of these.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
