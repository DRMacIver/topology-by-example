# Referee report on `normality-4.md`

The proofs were reconstructed by a reader who did not write them. As instructed, Theorem 1 of `normality-3.md` (N3) is
assumed, as checked in `normality-check-6.md`. N1 and N2 are `normality.md` and `normality-2.md`. Library declarations
were read, not built.

## 0. Errors first

1. **Lemma 6.** The level b < j "at which all high nodes of q^ are already different" need not exist: two high nodes of
   q^ may lie above one node of level j. The lemma is true; section 5 gives a proof without b.
2. **Lemma 7.** "Centred, so there is a common point" needs compactness. Reals must mean 2^omega or [0,1], or the sets
   must first be cut down to one bounded interval, which works for the real line.
3. **Proposition 4.** The extension that decides the colour must be made before the free coordinate is used, and it must
   be shown not to use that coordinate. One sentence is missing (section 4).
4. **Lemma 5 (iii).** It must say that Z is contained in A. Otherwise there is nothing to prove or the statement is wrong.
5. The dichotomy in section 3 is not a proof: joint compatibility of the conditions in the finite cover is missing, as
   the note says.

No error was found in Lemma 2, Lemma 3 or Theorem 1.

## 1. Verdicts

| Result | Verdict |
|---|---|
| Lemma 2 (FinitelyDecisive keeps goodness) | CORRECT |
| Lemma 3 (wide trees keep goodness) | CORRECT |
| Theorem 1 (Hp, not F, E: power T and plain T of 11, 11P, 12) | CORRECT, given N3 Theorem 1 |
| Proposition 4 (aleph1 Cohen reals: Hp and E) | CORRECT AFTER REPAIR (one sentence) |
| Lemma 5 (i), (ii), (iii) | CORRECT ((iii) with Z contained in A) |
| Lemma 6 (A(T), T Aronszajn) | CORRECT AFTER REPAIR (section 5) |
| Lemma 7 (A(T), T Souslin, point-countable closed families) | CORRECT for compact reals; easy extension to R |
| Dichotomy for (B) | GAP |
| Section 4, (C) | no new claim |
| `varying-11/11P/12-power-T`, `varying-11/11P/12-plain-T` | right models, values and rows |

## 2. Lemma 2

Let M be good, e = M cap omega1, p in M. For a task t = (B, p, g, n0) let D_t be the set of conditions a in M such that,
for some i >= n0, a forces the requirements at i or a forces e not in B(sigma_i). It is an element of V, not of M.

*D_t is dense in the poset of M below each r in M.* In M let e' be in B*(sigma) iff some a <= r forces e' in B(sigma) and
decides p(sigma,e') and the relevant values of g; choose such an a and call the decided values p*, g*. If e is in
B*(sigma_i) for almost all i, goodness of M gives i >= n0 at which h_e and f_e meet the requirements for B*, p*, g*. The
chosen a is in M, since sigma_i and h_e(i) are, and it forces the requirements for the task. If instead e is not in
B*(sigma_i) for some i >= n0, no extension of r forces e in B(sigma_i), so r itself forces the contrary.

Now list in type omega all D_t and the traces on M of the dense sets in M. The set D of pairs (n,a), a in the n-th set, is
in V and satisfies the hypothesis of `FinitelyDecisive` in the form used by
`Forcing/PartitionForcing/Poset.lean`: density is asked only below conditions of N, and D is not required to be in N.
The resulting q <= p has, for each n, a finite part A_n such that each r <= q is compatible with a member of A_n. So each
generic filter containing q meets every set of the list, by density. It is M-generic, and M[G] is good, since each task
for names in M is treated for all n0. In an iteration this is applied in V[G_gamma]. The two instances
`promisePoset_finitelyDecisive` and `thinPoset_finitelyDecisive` exist. QED

## 3. Lemma 3 and Theorem 1

*Dichotomy.* Let all nodes of A above t have at least 2k successors. If k successors of t' are fine, join their trees: this
is a k-wide tree from t' with a finite front, so t' is fine. If t is not fine, at each node which is not fine fewer than
k successors are fine. Keeping the others gives N, a wide tree, since numbers of successors tending to infinity still
do after subtracting less than k. If q' <= N were in E, choose s in q' beyond which q' has at least k successors at each
node. Then [q',s] shows that s is fine, but s is in N. As E is open, no member of E is compatible with N.

*Arithmetic.* At nodes of length at least m_n, A_n has at least 2(k_0+...+k_n)+n successors, and C_n has lost at most
k_0+...+k_(n-1). In Case 2 the loss becomes at most k_0+...+k_n, leaving at least k_0+...+k_n+n. In a replacement by U
the old losses are to be counted relative to U, which has at least k_n successors at each node; so more than n remain.
All nodes of T_n of length m_n are kept, and U cap C_n has no maximal node. A front of U meets each branch of U cap C_n, so
it stays predense below U cap C_n. For later stages m_(n+1) is taken after the front and after the place from which
A_(n+1) has enough successors. The limit q has more than n successors at nodes of length at least m_n: it is wide, and
its part above a node of length m_n is contained in the trees fixed at stage n.

*The task.* B*, p*, g* are defined in M for all sigma and all b, and goodness is applied at b = e. In Case 1, U is in M and
the finitely many decided values are bounded by p*, g*; monotonicity of the requirements in p and g then gives them for
each part of the front. The supremum over the second coordinate of g is a legitimate change of the task. In Case 2,
E(sigma_i,e) is dense below every condition which forces e in B(sigma_i); so N, which excludes E(sigma_i,e), forces
e not in B(sigma_i). The finitely many nodes t of length m_n may have different numbers i. The definition asks only that
some i >= n0 works in the extension, so this is harmless. QED

In the iterations the coded copy `wideBounded` is isomorphic to `widePoset`; goodness speaks of the extension only.

*Theorem 1.* Iterate, over the ground model of N3 with diamond, the posets U and Add(omega1,1) of N3 with the
real-adding iterands: promises (12), wide trees (11P), both (11).

- Goodness survives by Lemmas 2 and 3, and by N3 for U and Add(omega1,1); so F fails by N3, Lemma 5.
- UC fails by Add(omega1,1) cofinally often and N2, Theorem 5. Hence Hp.
- U and Add(omega1,1) are totally proper. So bounding, the partition of cell 11P
  (`preservesLines_of_totallyProper`), the covering properties and Souslin trees behave as in N1, Theorem 11. In cells
  11 and 12 the promise stages remain cofinal, which suffices for ~Pa (`PromiseStages.of_eq`). In 11 and 11P wide trees
  make old reals meagre cofinally often. In 12 promises have the Sacks property, so non(M) = aleph1.
- U treats all colourings of its stage by one product, so 2^aleph1 = aleph3 causes no bookkeeping problem.
- In power rows 2^aleph1 > c, so there is no uncountable Q-set. The <omega2-closed collapse of 2^aleph1 adds no
  omega1-sequences of old elements, so Hp, ~F, E and all other values pass to the plain rows. (A new instance of F or UC
  would be coded by omega1-many reals or ordinals, so none appears.)
- The count is right: CH T, and power T and plain T of the six cells 8, 10, 11, 11P, 12, 12P: 1 + 12 = 13.

## 4. Proposition 4

*Repaired proof.* Let E0 and (d(e)) be data for UC in V'. By the ccc there is k : omega1 -> omega1 in V, k(e) >= e, such
that the statement "e in E0" and d(e) have names in the product P_k(e) of the first k(e) copies. A is the set of e in E0
such that the first value of the Cohen real with number k(e) is 1. Let p force that r witnesses UC for A. There is in V
a club D such that r|e has a P_e-name for e in D. As E0 is forced to be stationary, there are e in D above the support of p
and p1 <= p with p1 forcing e in E0. This statement and p depend only on coordinates below k(e), so p1 may be replaced by
p1|k(e). *Extend p1|k(e) inside P_k(e)* to p2 deciding which colour r|e and d(e) prescribe at e, or that they prescribe
none. This is a statement about P_k(e)-names, so the extension can be found there. The coordinate k(e) is not in
the support of p2; give its real the other first value. The condition forces that r fails at e. As p, r were arbitrary,
UC fails. So Hp holds. An uncountable Q-set would give UC by N2, Theorem 4. QED

The hypothesis "over any V" is right: nothing about V is used.

## 5. Lemmas 5, 6 and 7

**Lemma 5.** (i) For uncountably many conditions and a limit d, choose one of them not having d as a tip and with a tail
of parts above d. Its function below d and the finite traces on d of the ladders of its tips above d are bounded in d.
Fodor and a counting of finite sets give a stationary set with one trace r. A condition q <= r is compatible with p_d
for d above all ordinals of q, since below d the ladders of p_d contribute only r. The same argument in pairs, after
thinning so that the conditions beyond the trace occupy disjoint intervals, shows that finite unions are conditions.
(ii) A failure of LC gives uncountably many p_d forcing that w_d is not covered by earlier members. In V finitely many
earlier members of the centred subfamily cover w_d by compactness, and a common lower bound contradicts this. The same for
point-countability: a centred family of nonempty compact sets has a common point.
(iii) Let r force Z uncountable, contained in A, with closure missing {x_c : c not in A}. Take p_d <= r forcing d in Z, for d in an
uncountable set Z0, thinned as in (i), with r' <= r. Remove the countably many d for which x_d is not a condensation point of
{x_d : d in Z0}. The hypothesis on the rest gives c not in A such that every neighbourhood of x_c contains
x_d for uncountably many d in Z0. Some q <= r' forces a basic neighbourhood O of x_c to miss Z. For all but countably many d
in Z0, q is compatible with p_d; choose one with x_d in O. Contradiction. QED

**Lemma 6, repaired.** Let r, Z, p_d be as in (iii) with A(T) for U_f. Thin out so that p_d is the disjoint union of r and
nodes of height at least d. (A Delta-system does this, r being enlarged by the root.) If n = 0 for uncountably many d, then r
forces them all into Z, and the hypothesis on A applies in V. Let M be a countable elementary submodel with the data,
j = M cap omega1, and z = {z^1,...,z^n} the set of restrictions to level j of the new nodes of p_d, the same for an
uncountable set Z1 of d. Take c not in A such that every neighbourhood of x_c contains x_d for uncountably many d in Z1.
The set r cup z is a condition. Let q^ contain r cup z and force a basic neighbourhood O of x_c to miss Z. Let s be the
set of nodes of q^ of height < j, and q^1,...,q^l the others. The z^k are among these, so l >= n > 0, and s cup z is an
antichain.

Let W be the set of conditions q <= r with q = s cup {q^1(q),...,q^l(q)}, l distinct nodes outside s, which force O to
miss Z. W is in M, since s, O, l are, and q^ is in W.

*Suppose each q in W cap M has i, k with q^i(q) < z^k.* Colour q by such a pair (k,i). For each colour, the nodes q^i(q) of the
members q of that colour are below z^k, hence form a chain. So every finite subset of W cap M has a colouring by
pairs (k,i) in n x l such that nodes of one colour, taken at index i, form a chain. By elementarity this holds for every
finite subset of W, and by compactness for W. Choose a colouring of W in M. For each colour the chain is in M and
countable, as T is Aronszajn, so it is contained in M, and its nodes have height < j. But q^ is in W, and whatever its
colour (k,i), the node q^i has height at least j. Contradiction.

So some q in W cap M has none of its nodes q^i(q) below any z^k. The nodes of q have height < j, so they are not above
any z^k, and s cup z is an antichain. Hence q and
every p_d with d in Z1 have an antichain as union: nodes of p_d outside r extend some z^k, and a node of height < j is
comparable with such a node only if it is below z^k. Choose d in Z1 with x_d in O. The common extension forces d in Z
and x_d not in the closure of Z. Contradiction. QED

**Lemma 7.** Let p_a force the new real x into J_a for uncountably many a. The poset R of countable antichains with
promises is totally proper for a Souslin tree. If the family (p_a) has uncountably many conditions with a common part
s, the promise belonging to it is satisfiable, and by density the generic antichain contains p_a minus s for uncountably
many a. These p_a are pairwise compatible, and finite unions of them are conditions. For a finite set of such a a common
extension forces x into the intersection of the J_a, which is thus nonempty in V (absoluteness for closed sets).
By compactness all of them have a common point. R adds no reals, so the point is in V, and it lies in uncountably many J_a; this
is false in V, and R adds no countable subset of omega1 that could change it. For subsets of R choose first an integer
m such that uncountably many p_a, after extension, force x in [-m,m], and use J_a cap [-m,m]. QED

**Dichotomy.** One would need for some j finitely many earlier conditions jointly compatible with each other and
with p_j whose clopen sets cover w_j. Compactness gives such a condition for each point of w_j and a finite subcover, but
not their joint compatibility. Verdict GAP. The remark is right that Y x Y hereditarily Lindelof with Y compact
makes Y metrizable (the diagonal is then a G_delta).

## 6. Yaml

The six entries `varying-11-power-T`, `varying-11-plain-T`, `varying-11P-power-T`, `varying-11P-plain-T`,
`varying-12-power-T`, `varying-12-plain-T` give the values of the cells, Hp, ~F, E and the corresponding value of X. They
agree with sections 2 and 3. The consequences ~O => LC, ~UC => ~UL and ~F => ~Fp are used correctly. They may be marked
checked on the strength of this report and `normality-check-6.md`. Proposition 4 to Lemma 7 have no entries, rightly.

## 7. Order of lemmas for Lean

*Theorem 1.*
1. Goodness: tasks as elements of a transitive model; "good countable elementary submodel" over the ladder and
   (h_e), (f_e) from diamond (N3, Lemma 4); goodness of stationarily many submodels implies ~F (N3, Lemma 5).
2. Preservation at limits of countable support iterations (N3, limit lemma), with the interface of
   `ProperIteration`.
3. Lemma 2 for `FinitelyDecisive`; instances `promisePoset_finitelyDecisive`, `thinPoset_finitelyDecisive`.
4. Wide trees (`IsWide`, `succs`, `widePoset`): k-wide from a node; fine nodes; the dichotomy as a statement on finitely
   branching trees; then the fusion with (A_n, C_n, k_n, m_n), next to the existing `Different/Fusion.lean`; transfer to
   `wideBounded`.
5. U and Add(omega1,1): totally proper, pic, goodness.
6. The iteration with `supplies_wide_isPicIn`, `supplies_wide_givesBounding`, `supplies_wide_makesMeagre`,
   `supplies_wide_preservesSouslin`, `supplies_promise_isPicIn`, `supplies_promise_givesBounding`,
   `PromiseStages.of_eq`, `PromiseStages.avoiding`, `preservesLines_of_totallyProper`.
7. ~UC (N2, Theorem 5), hence Hp; `realised_of_power`; the collapse (`Forcing/PowerCollapse`).

*Proposition 4.* Names in initial segments of a finite support product; the club D; restriction of conditions; the
free coordinate; N2, Theorem 4 for Q-sets.

*Lemmas 5 to 7.* (a) Traces and Fodor for U_f; (b) `(iii)` as a preservation lemma stated for any poset with property (i);
(c) Lemma 6 from finite colourings, compactness and countability of chains; (d) Lemma 7 from the poset R
(`exists_spread`) and compactness of 2^omega.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
