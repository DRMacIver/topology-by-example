# Referee report on `normality.md`

Every proof was reconstructed on paper. Nothing was run in Lean: Lean statements and proofs were only read. "Read" for a
paper means that I read the statement in the paper itself.

## Errors, in order of importance

1. **Section 5, "So X is exactly the 'weak' form of F": FALSE as stated.** Taylor's equivalence (Theorem 3.1, read) is for sequences of
   character at most c, not for first countable spaces. Counterexample: model 2 satisfies F+ (Theorem A), so the weak form of F too,
   but 2^aleph0 = 2^aleph1 there, so X fails. Repair: "X is equivalent to the weak form for spaces of character at most c; it implies the weak form of F, and
   the converse fails in model 2." No value or rule depends on the sentence.
2. **Theorem A, case 2: gap in "and G' is generic".** Genericity at each stage does not give genericity at limits. Repair R1.
3. **Theorem A, case 2, applied to models A and A1.** In Lean the iterand is a copy of random forcing on omega1 given by a chosen enumeration
   (`fsNicePreorders`, `FSRandomStage`), so it is not definable from ground parameters. Repair R2.
4. **Theorem B: "P has size at most aleph2" fails as written for the countable-support models.** The Lean posets consist of nice names, and over model 5a there
   may be 2^aleph1 > aleph2 of them. Repair R3.
5. **"Diamond for stationary systems at aleph1 suffices for Hp" does not follow from what is cited.** The Lean theorem at aleph1 gives F, but Corollary 2 needs F+,
   and section 3 itself says that F => Hp is not known. Repair R4.
6. **Not Hp, (i)**: "replace `cantorQ` by a Q-set of size aleph1" needs a line. Repair R5.
7. Wording: 5b is L[Add(omega1,aleph3)] followed by one Cohen real and then aleph2 more, which is harmless. "Adding reals afterwards restores F" is
   proved only for the kinds of extension in Theorems A and B. The sentence "a model with not CH must keep uniformizing" is a heuristic, not a result.

## Verdicts

| Result | Verdict |
|---|---|
| Section 2, combinatorial form, Moore space form | CORRECT |
| Stationary reduction | CORRECT |
| Lemma 1 | CORRECT |
| Corollary 2 (F+ => Hp, MA(aleph1) => Hp) | CORRECT, given Gruenhage-Koszmider (a), (c), confirmed only at second hand |
| "Diamond at aleph1 suffices for Hp" | CORRECT AFTER REPAIR (R4) |
| Key lemma | CORRECT |
| Theorem A, case 1 (Cohen, random) | CORRECT |
| Theorem A, case 2 (iterations) | CORRECT AFTER REPAIR (R1, R2) |
| Theorem B | CORRECT AFTER REPAIR (R3) |
| Theorem C | CORRECT |
| Theorem D | CORRECT |
| Q-set => not F | CORRECT |
| Ladder uniformization => not F | CORRECT |
| CH does not decide F | CORRECT |
| "X is exactly the weak form of F" | FALSE, repaired in item 1 |
| Not Hp (i) | CORRECT AFTER REPAIR (R5) |
| Not Hp (ii), with CH | CORRECT |
| Table of section 1 | CORRECT with R1-R3 |
| Rules of section 6 | CORRECT |
| Counts of section 7 | CORRECT |

## The points the brief asked about

**Size of names.** By section 2 a system is a relation on a set of size aleph1. In a ccc product or measure algebra it uses at most aleph1 coordinates. In an
iteration it appears at an earlier stage. In Theorem B it uses the generic of P and aleph1 coordinates, by the aleph2-cc. The index set
need only be directed, and to make the intersections empty one takes its product with omega.

**Where normality is used.** Once, in W[G], for the set A. The function p has no small name, and none is needed. Only p|delta and A|delta matter; their
values are decided by members of G n M* = G' n M*. A condition c in G n M* forces that p normalises A, so the same holds for G'. Since E is in W, the closure of
the union below delta is the same for both generics. So the least g with d_g in it is the same point, and the side on which it falls is the same. But
A(g) differs from A'(g). Pressing down enters only through "S(p) is stationary", which gives M* with M* n omega1 = delta in S(p).

**Product and measure algebra.** An element of the measure algebra has countable support, and one in M* has its support inside M*. The enumeration of the remaining
coordinates is injective and in M*, so for g outside M* the g-th coordinate is outside M*. Flipping a digit preserves the measure. This works over any V.

**Iterations.** The flip does not fix names from later stages in general. It fixes the members of the generic filter that lie in M*, which is all the key lemma uses. The induction in
the manuscript is right: supports of conditions in M* are subsets of M* and omit xi_g; digits of c(eta) are decided in G_eta n M*; at a limit, c is in the
filter iff all its restrictions are.

**Added subsets of omega1.** Conditions in M* have countable domains inside M*, so changing H_j(g) for g outside M* affects none of them. Add(omega1,mu)
is computed in V and need not be sigma-closed over W.

## Repairs

**R1 (genericity in Theorem A, case 2).** Work over V with the whole iteration P, not with a quotient. Let i be the definable involution at stage xi; it
is an automorphism of the completion, given on a dense set. Define automorphisms pi_eta of P_eta by recursion: the identity for eta <= xi; at xi + 1 apply i to
the last coordinate; for eta > xi put pi_{eta+1}(c) = pi_eta(c|eta) followed by pi_eta applied to the name c(eta). The iterand at eta is defined by a formula with parameters from V,
so its name is invariant under pi_eta, and this is a condition again. Supports do not change, so the pi_eta fit together at limits of either kind of support. Hence
G' = pi[G] is V-generic with V[G'] = V[G]. As pi is the identity on P_alpha for alpha <= xi, the system E in V[G_alpha] is unchanged. At stages other than xi the
generic reals are the same, because the two filters give the same models there. This is the G' that the manuscript describes. The involutions are correct. The Lean trees for Miller and Laver
forcing use all finite sequences, not only increasing ones, so exchanging 2k and 2k+1 in the first coordinate is allowed. For Mathias forcing use the
dense set of conditions that decide whether 0 is in the set, and for Hechler forcing those with nonempty stem.

**R2 (models A, A1).** Random forcing of V[G_eta] and its chosen copy on omega1 are isomorphic in V[G_eta], or have isomorphic dense sets. By induction on eta the
Lean iteration is therefore forcing equivalent to the finite-support iteration of random forcing as defined in each stage, and has the same extensions. Apply R1 to the latter.
Theorem B with R3 also covers A1.

**R3 (Theorem B).** Replace "P has size at most aleph2" by "P has a dense set of size at most aleph2", or the same for its completion, and pass to that dense set.
For the finite-support models (7b, A1) the conditions form a set of size at most aleph2 literally (`hasInjectionIn_fsDomain_aleph2`).
For a countable-support iteration of length omega2 of proper posets of size at most aleph1 over CH, show by induction that the completion of P_eta, eta < omega2, has a dense set
D_eta of size aleph1.
* *Successor.* The iterand is named by an enumeration in type omega1. By properness every name for an element of it can be read, below a stronger condition, from countably
  many members of D_eta, and aleph1^aleph0 = aleph1.
* *Limit.* Given c, take a countable N containing c and the iteration. The Boolean value of "G n N is N-generic and contains c" is nonzero, is below c, and
  depends only on the collapse of N, the image of c, and the embedding of the countable set N n U_{xi<eta} D_xi. There are aleph1 such data.

At omega2 every condition has bounded support, so aleph2 conditions suffice.
Another route avoids this. Theorem A, case 2, with R1 applies directly to 11a, 13a, A1, B1, since it allows any ground model, and case 1 applies to 5b, 9a, 9c, 9e. Among the library models only 7b
then needs a nontrivial P in Theorem B, and 5a needs the trivial one. The power rows of cells 2B, 3, 4, 5 use Theorem B; their Lean ground is `exists_ctm_ch_large_power`.

**R4 (diamond at aleph1 gives F+ directly).** Let an omega1-system come from a normal space and be unseparated. Let f code (A,p), and let T(f) = S(p). This is a system of stationary sets
in which T(f) n (alpha+1) depends only on f|alpha, after restricting to a club. Diamond gives guesses (A_alpha, p_alpha) such that for each f the set of alpha in T(f) with f|alpha guessed is stationary.
Let g(alpha) >= alpha be least with d_{g(alpha)} in cl U_{b<alpha} N(b,p_alpha(b)), if there is one. Let C be a club closed under g; then g is injective on C, as
alpha < beta in C gives g(alpha) < beta <= g(beta). For alpha in C put g(alpha) in A iff d_{g(alpha)} is not in cl U_{b in A_alpha} N(b,p_alpha(b)). If p normalises A, take
alpha in C n S(p) where (A,p) is guessed. Then g(alpha) is in A iff its point is in the closure of the union over A n alpha, contrary to the choice of A. Hence diamond for stationary systems at
aleph1 gives F+, and Hp by Corollary 2. For model 1 there is also Taylor, Corollary 4.6.

**R5 (not Hp, (i)).** A subset of a Q-set is a Q-set, so take Q of size aleph1. An uncountable Q-set gives 2^aleph0 = 2^aleph1, so aleph1 < c. A separable metrizable space of size less than c is
zero-dimensional, so Q embeds in the Cantor set. Its Mrowka space is completely normal by `completelyNormalSpace_of_relative_fSigma`. Reading `Selections.lean` and `Answers.lean` confirms the
stated division of the hypotheses: the tree in `exists_layer`, b > aleph1 in `finite_selections`, MA(sigma-centred) and not CH only in `supports`, and c = aleph2 not at all.

**Not Hp (ii), why it is correct.** Membership in `Cond` requires every coordinate in the support to be good, `Good` passes to smaller conditions (`Good.of_below`), and `Good.raises`
supplies the hypothesis of `dist`. So the whole poset is omega-distributive: no new reals, omega1 is kept and CH survives. There is no joint Lean certificate, as the manuscript says.

## Models

Constructions read in the notes and in `lean/TopologyByExample/Forcing`:
* 1 is L. 2 and 3 add aleph2 and aleph_omega Cohen reals to L. 9, 9a-9e add aleph2 random reals by the measure algebra to L, 5a, 2, 5a with aleph2 Cohen reals, 7a and 7b.
* A is a finite-support iteration of random forcing over L. 11, 13, B are countable-support iterations over L of Laver, Miller, Sacks forcing; 11a, 13a, A1, B1 are the same over 5a.
* 7b starts from L[Add(omega1,aleph3)] and iterates sigma-centred posets built from chosen ultrafilters. Theorem A does not apply; Theorem B does, literally.
* 6b and 7a have a Souslin tree, MA(sigma-centred) and not CH, hence a Q-set and b > aleph1. 4, 6, 8, 10, 12 satisfy MA(aleph1).
* The notes say that the Lean proofs of the plain T *rows* of cells 6 and 9 force with a Souslin tree S as well as adding random reals. I did not read that file. If S lies in the ground V, then
  V[R][S] = V[S][R] with the same measure algebra, since S adds no reals, and Theorem A applies over V[S]. The manuscript's own route, Theorem D from the power row, avoids the question.

## Rows

`tools/universe_properties.py coverage` runs and reports 93 of 101 rows realised. A script using `allowed_assignments` gives 101 rows: 35 with E false; 66 with E true, of which 2 have CH;
7 with a tree, a Q-set and Hu; 1 with MA(aleph1). The yaml file contains all the rows claimed for F+ and F:
* F+: 13 x 2 tree rows, 4 tree-free rows of cells 6 and 9, and the CH row of model 1, so 31.
* F only, by Theorem C: 4 (plain T of cells 11, 12; plain S of cells 1, 5).
* Left: 31, namely 30 rows with not CH, 4 of them in cell 2, and one CH row.
* Hp: 1 true, 7 false, 93 undecided.

Two of the seven rows where Hp is false (the Q rows with a tree in cells 2 and 6) are not known to occur. The manuscript should say so.

## Sources

* **Devlin-Shelah 1979**: section 3 read. Theorem 3.4 (GCH, proof referred to Shelah's paper on Whitehead groups), Lemmas 3.7, 3.8 and Theorem 3.9 say what is claimed.
* **Taylor 1981**: Theorems 2.1, 3.1, 5.1 and Corollaries 2.3, 4.6 read. As claimed, except for item 1 above. Theorem 5.1 is over a model of V = L.
* **Larson-Tall, preprint**: Lemma 14 with its proof and the next paragraph read. It gives Theorem C, for countable indices only. Their Lemmas 10 and 11 concern diamond for stationary systems after adding
  aleph2 subsets of omega1 and then a ccc poset of size aleph1, and are independent support for part of Theorem B.
* **Gruenhage-Koszmider 1996: not read.** The journal site refused the download. Tall, arXiv 1104.2795 (read, pages 1-3), states (a) as Lemma 7 and (c) as Proposition 8 and credits both to them.
  The published abstract gives (c) and the metacompact statement (d) in the form with MA for sigma-centred posets.
* Not checked: Dow-Tall, the companion paper of Gruenhage-Koszmider, Shelah's Whitehead paper, Yakovlev.

*This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.*
