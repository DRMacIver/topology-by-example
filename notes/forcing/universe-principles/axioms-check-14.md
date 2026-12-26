# Second reading of the proofs written by the referees in axioms-check-11.md and axioms-check-12.md

23 December 2026. Material: check-11, 2.1 to 2.3 and 2.6 (its errors 1, 2, 4); check-12, 3.3 and 4.1.

**Independence.** I am the author of `axioms-6.md`, where the faulty versions stand, but not of these repairs. For each item I made my own proof from the statement and the definitions, then compared line by line. I had both reports open in full before that, so the outline of each proof was known to me. A reader who has seen neither would be more independent.

## 0. Errors and verdicts

No error was found. Four places need a sentence more; they are marked *Addition*.
*Depth.* Sections 2 to 4 were reconstructed in full. In 5 the weight estimates and the label clauses were recomputed against the Lean definitions; in 6 the clauses for 5.3 and 5.5 were read once, without a full reconstruction of 5.3. A third reader for 6 would add confidence.

| Item | Verdict |
|---|---|
| check-11, 2.1: the set D is dense | CORRECT |
| check-11, 2.2: Lemma M, merging for disjoint supports | CORRECT |
| check-11, 2.3: Theorem Z at stages of cofinality omega and omega1 | CORRECT |
| check-11, 2.6: (Pr) => LabelledUnbounded, and the converse | CORRECT |
| check-12, 3.3: Step Lemma, fusion, Proposition Q | CORRECT |
| check-12, 4.1: coded conditions, Lemma C, consequences for 5.2, 5.3, 5.5 | CORRECT |

## 1. The dense set D (check-11, 2.1)
Induction at beta in C. Decide the stem, the index and the levels of p(beta), and take p'' in D_beta below this, with index and levels in its support and with height at least that of p(beta). Add to p''(gamma') the promises of p(beta) of level < gamma', and to p(beta) all promises of the p''(gamma').
- *The clause on promises.* For gamma'' < gamma' the promises of p''(gamma'') occur in p''(gamma'); for gamma'' > gamma' those of level < gamma' are the ones of p''(gamma'). So p(beta) and p''(gamma') have the same promises of level < gamma'.
- *Height.* The index alpha is in the support, so the height k is a point of A_alpha. The stem of p(beta) is prolonged by the point k and by F_alpha below k, which the stem at alpha decides.
- *Index.* It is raised to the last coordinate below beta. This is allowed: along the support each coordinate follows the one before it above k, for all promises in question.
Nothing changes if P_(zeta+)-names replace P_(zeta+1)-names, as zeta+ <= gamma for zeta < gamma in C.

## 2. Lemma M (check-11, 2.2)
*Reconstruction.* Two things can go wrong: a new point of a stem which is not in the set of the index, and a promise which is not followed between the old index and the new one.
- *Lengthening p.* At its first coordinate in C the promises have level mu, by the clause on promises applied to that coordinate, and the index is mu. So hypothesis (3) is exactly what is needed. At later coordinates the index is a coordinate that has just received the same points and values.
  *Addition:* k is a point of the stem of r(eta), since by (2) that stem agrees with the one of p(eta) up to k, and k is the last point there. So the part above k consists of whole blocks.
- *The merged condition t.* The new index s_(i-1) must contain the last point n' of the stem. It does: t(s_(i-1)) has height n', and n' is in A_mu.
- *t is below p.* A promise B of p(s_i) has level at most s_j, the old index. It is a promise of t at each s_m, j < m <= i, because level(B) <= s_j < s_m. So F on B is handed on from s_j to s_(i-1), block by block; blocks of the later sets are unions of blocks of the earlier ones. Only promises of level at most s_j matter for the change of the index, and these are all promises of p(s_i).
- *Where the order of the supports is used:* nowhere. Disjointness is used for the stems and for the free coordinates.
Agrees with the report.

## 3. Theorem Z at a limit of C (check-11, 2.3)
*My order.* (i) A common accumulation point h* of the level-mu promises has to be a real of V' = V[G_(mu+)], so (Pr) is needed in V' and not at eta. (ii) h* is promised with index mu, and this restricts the stem of each later r to be legitimate for F_mu. (iii) For xi with h_xi = h* below the height of r the stem of r is then legitimate for p_xi, and Lemma M applies.
- The sets K(O,M,gamma) are directed downwards since N(l,M) decreases with M; the point h* is in K(O,M,gamma') for all gamma' > gamma, so there are unboundedly many good xi for each r.
- The supports above mu are pairwise disjoint, so r meets only finitely many of them.
- The points k and n' are in A_mu: k by p_xi|mu+ in G, n' because r(eta) extends q0(eta), whose index is mu.
- q* is below p_zeta, so it forces the witness into Y'.
  *Addition:* mu has to be outside the supports. At cofinality omega1 take mu in C above the root; as the supports are disjoint above the root, all but one avoid mu.
- The case of cofinality omega is the case where nothing but eta is left above mu. The error in my version, which allowed r with an index above theta', is real, and Lemma M removes it.

## 4. Lemma 4.3 (check-11, 2.6)
*(Pr) => LabelledUnbounded.* The danger is that c_rho(j) >= M happens at a small j, where the relation says nothing. If all c_rho in question have one restriction t to m, a number M above the values of t excludes j < m; and for m <= j <= l the finitely many witnesses v_j are valid in a neighbourhood of y, as the relation is open in the label. This is the report's proof.
*Addition:* if l < m the first part alone gives the contradiction.
*The converse.* I checked it again against the definition in `Forcing/CanjarQSet/Labelled.lean`: the exceptional set H is a subset of a countable set and eventually constant, the relation it codes is total at each label that occurs, and `Hits.up` passes from one rho to all later indices.

## 5. Proposition Q (check-12, 3.3)
The definitions were compared with `Tree.lean`, `Walk.lean`, `Weight.lean` and `Catches` in `CodeStep.lean`.
- *Values.* Existence is compactness of 2^omega. Moving up a walk keeps a value because the definition asks for arbitrarily large m'. *Dichotomy:* if no element below p' has a value in U, every element below p' has a value outside U, hence one in U for the complement.
- *Step Lemma, weights.* I recomputed: part 1 is at most the sum of 2^(-len m) over m >= m_i, at most 2^(-i-2); part 2 at most 2^(-i-3); in part 3, len(e+1) - len(e) = 2e+3, so it is at most 2^(-2e-2), and 2e+2 >= i+3 as e >= m_i >= i+3; part 4 at most 2^(len e) times 2^(-len(e)-i-3). Sum at most (5/8) 2^(-i).
  Each A_i is in V, as `Catches` asks: it consists of finitely many strings and of tails of finitely many light sets of V.
- *Step Lemma, strings.* Between |s| and |s|+m_i the node u follows the walk from s, whose strings are in E+ and so in S; from there on all strings are in A_i. The strings missing at u are in G_i and have length at least |u|, so they are in A_i.
- *Labels.* `off` concerns nodes that are not big, `on` big nodes. For l in N outside Y the subtrees avoid the label at all nodes from some level, and this is inherited by all later elements, which lie below. For l in N in Y the label is present at the chosen big nodes. For a listed point outside N neither a single successor nor a missing string is a label from some step on. For the other points S contains only finitely many labels.
  *Addition:* when l enters L at step c, the walk part of that step may still use the label of l outside Y. This concerns finitely many levels only.
- *Fusion.* The number n_c may depend on the states, as each application of the Step Lemma is for one n; the sequence (n_c) need not be in N. The statement (2) uses the elements *before* step c, and F_v decides A' up to n_c according to them. Correct.
- *The numbers.* n_(c-1) = k_(2c), j >= k_(2c+1) >= g(k_(2c)), and there are finitely many increasing sequences with entries at most n_(c-1). Correct; "U nonprincipal" is used when the finite part below k_0 is dropped.

## 6. Coded conditions (check-12, 4.1)
- *Pointwise genericity.* Silver: if x contains the fusion q, then x restricted to the first n free intervals is one of the fillings t, and p_(n+1) united with t is in the n-th dense set and is contained in x. Random: x avoids all null sets coded in the countable model. Both hold for every x in any larger model, since "x satisfies q(i)[g|i]" is Borel.
- *Limits.* If p_(n+1)|a_n is in the filter of g|a_n and q on [a_n, a_(n+1)) is built below p_(n+1), then p_n|a_m is in the filter for all m >= n. The filter at the limit is directed: if no extension of d has a restriction incompatible with one of p|beta, p'|beta, then d is below p and p' in the separative order.
  The enumeration of M is taken from outside M, so limits which have uncountable cofinality in M cause no trouble.
- *Density.* For p in P^S and the collapse M of a countable elementary submodel, the values p(i)[G_i] are reals and are computed alike in M[g|i]. So a condition q of the lemma forces p into G.
- *5.3.* If a countable model M thinks that p1 below p~ forces the negation of psi, a generic g over M through p1 satisfies the negation, by Borel absoluteness; conversely take the collapse of a submodel that contains a coded p1. So the clause is Pi^1_2.
- *5.2, 5.5.* The number of coded conditions in L[b] is at most the continuum of L[b]; and p~_a stays pointwise generic over Nb, because only its first coordinate is made stronger. Correct.

## 7. Consequence
All entries listed in check-11, 5 and check-12, 6 may be marked checked, with the sources given there.
Nothing was compiled. No memory note was used. Reading and reconstruction from 03:01:49 to 03:03:28 and after; writing finished at 03:04:52 (UTC, from `date`).

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
