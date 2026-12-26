# Report on `property-B-12.md`, sections 1.1, 2, 5.2, and on (M1), (M2)

Material: the manuscript in full; `property-B-8.md` 1-4; `open-implications.md`, section 11 ("[11]"); `property-B.md` section 2 and `property-B-2.md` 2.3-2.7. Lean: section 7. No build, no paper opened. "PROVED HERE" below is my proof without a second reader. Sections 4 and 6 are not judged.

**Result.** The combinatorial core is right, but as written it does not apply to the options which an iteration produces. A repair is proposed; it moves a definite further demand into (M2). Granted that demand, 2.5 and 2.6 can be closed completely (proofs below). 5.2 contains a false step and needs another hypothesis. (M1), (M2) are plausible and I could not refute them; neither is proved. **No value for any row.**

## 0. Errors, most serious first
1. **2.3/2.4: "models N[G_i] with the same nodes" does not occur.** The options come from different generics of the coding stages. These add reals, so N[G_1] and N[G_2] have different nodes. The common number c is needed exactly for such options. With different numbers c_i for different options the proof of 2.4 fails: r_s(c_1), r_s(c_2) may differ for each k, and a later condition, which knows r_s, may always choose the option on the wrong side. *Repair:* section 2.
2. **5.2 uses "hereditarily separable" where it needs a condensation point.** That some q_z has uncountably many q_{z'} in each neighbourhood is a consequence of hereditarily *Lindelof*. A hereditarily separable space may be uncountable and locally countable (Ostaszewski's space, MEMORY). *Repair:* assume an uncountable antichain of nodes z (section 5). In universes with a Souslin tree this is a real extra hypothesis.
3. **2.4: which options are "relevant" is not defined.** An option is a finite set; it has no limit points. *Repair:* the witness for stretch k is a finite clopen cover (O) together with sets I(O) of options; an option i outside I(O) comes with a condition which forces D n O to be finite. If w is a limit of D and w is in O, the true option is then in I(O).
4. **2.5, second case:** the detour through D_b is not needed. 2.6 can be written out with a quotient. Both proofs are in section 4.
5. **3.3:** the set E need not be in N, so u_c need not be measurable; use outer measure, or say that E is Borel in the case at hand. The losses must be u 2^{-n-2}, not u/4 each time. The gaps named in 3.4 are real gaps.

## 1. Item 1.1, random reals last: CORRECT
*After adding aleph1 or more random reals by a measure algebra there is no uncountable Q-set.* Proof of [8] 1.2 checked: let i_u be different coordinates outside the supports of the x_u, and Y the set of the x_u with first bit of r_{i_u} equal to 1. A code F of Y has countable support, so some i_u lies outside supp F u supp x_u. The bit is random over V[F,x_u], but it is computed from F and x_u. Contradiction. b does not occur. In Lean: `RandomSouslin/QSet.randomPoset_not_existsQSetIn`, hypothesis aleph1 contained in kappa, over any countable transitive model (statement READ). 1.3 is also right (Fubini). The conclusion "random and coding steps must alternate cofinally" is right for iterations in which the random reals are to serve all nodes: a tail of aleph1 random reals is excluded.

Section 0, item 2 (random bits after a Sacks real): [11] 2.3 was an outline for the levels Delta(y,s). The new levels v_s do change the situation, as distinct late points can have one common value; the statement "2.4 gives the opposite" holds only relative to the repaired (M2).

## 2. The Lemma 2.3
### 2.1 As stated: CORRECT
* *Coherent enumerations.* At a limit a of cofinality omega the requirements at step x are: coherence with f_y, y < x, and with e on Z_x n a_n. Merge them into one increasing sequence W_n = Z_{y_n} u (Z_x n a_n), with coherent finite-to-one g_n, and take max(g_n,n) on W_n \ W_{n-1}. Correct, in ZFC, for omega2.
* *Omega is compact and metrizable:* a limit of side functions defines a path, which is a maximal chain, and the levels are finite and locally constant off the node. Correct.
* *The Lemma.* With a = Delta(w',w): nearness gives e(w|a) > M. The case Delta(y_j,w) = a cannot occur, since then e(w|a) <= M; this should be said. For Delta(y_j,w) > a the side of y_j at all nodes of w' is that of w, so v_{w'}(y_j) = v_{w'}(w). For Delta(y_j,w) < a the value lies in the interval [v_w(y_j), e(w|Delta(y_j,w))], and these intervals are disjoint. Correct.

### 2.2 The form which is needed (PROVED HERE)
**Lemma'.** *Let Z be a countable set of nodes, closed under restrictions and under s -> s^0, s^1, with one system r_s, e_s for s in Z, and coordinates in N. Let Omega_Z be the space of its maximal chains. Let D_1,...,D_h be sets of points of X, each countable, in any models which contain Z's data. For w in Omega_Z call D_i present at w if each neighbourhood of w, given by sides at nodes of Z, contains infinitely many points of D_i. Then for given m, r there are finite P_i and a neighbourhood O of w such that for each w' in O, w' not w, there is one c > m such that each P_i with D_i present at w contains r points with different values at w' or a point with value c at w'.*
*Proof.* If infinitely many points of D_i do not extend w, choose y_1,...,y_{2r} among them as in 2.3. If not, infinitely many points of D_i extend w; put one of them into P_i. It has the same Delta to w' as w, hence the value c = v_{w'}(w). The rest is the proof of 2.3. It uses the sides at nodes of Z only, and not that w is outside N[G_i]. QED
So points of different models are allowed; what must be common is the set of nodes *on the chains considered*.

### 2.3 How it is to be applied (LEAD, this is a demand on (M2))
Let the fusion for stretch k branch at the coding stages c_1 < ... < c_j of N. Options which agree below c_i are given over one N[G_{c_i}]. Let Z_i be the set of nodes in N[G_{c_i}], and Z_{j+1} that of N[G]. Demand: *for each i, the options which agree below c_i serve together over Z_i, in the sense of Lemma'.*
Let w be the first restriction of s outside N[G], and i least such that all w|b are in Z_i. For i > 1 some w|b is not in N[G_{c_(i-1)}]. By genericity N[G] n V[G_c] = N[G_c], so w|b appears after stage c_{i-1}, and so does s. Now r_s is random over the stage at which s appears, together with the later random reals. *That model knows the generic filter below c_i, so it knows which options agree with the truth there.* Only these are relevant at s, and they serve together over Z_i. If w itself is the centre of a neighbourhood in the cover, options for which infinitely many points extend w and finitely many others are near w can be discarded at s, because w is not in N[G].
So the model M of 2.4 must be the *stage of s* with the random reals of N added, not only a model with s and the r_{s|b}. (M1) says that r_s is random over it. With this reading 2.4 receives what it needs.
*What remains to be proved for (M2):* the h(k) branches must be found over one N[G_{c_i}] **and with the same later random reals**, since r_s for s in Z_i may have a coordinate after c_i. This is gap 3.4 (b) of the manuscript, but in the form above, for each i.

## 3. Theorem 2.4: CORRECT AFTER REPAIR (0.1, 0.3, 2.3 above)
* *At w.* The values refer to e_N; those for e_w agree when they are larger than both functions on the finite set of differences.
* *s to s^i.* A set of R values has at least R/3 of side i except with probability at most e^{-aR}; there are at most h(k) options, and the sum converges by the hypothesis with 3n in place of n. The numbers c_k tend to infinity, so r_s takes the bit i on infinitely many. The list of the c_k is in M. Right. There are uncountably many s, but each has its own null set, and r_s avoids it because it is really random over M_s: no single condition has to serve them all.
* *Limit s.* This is the best point of the manuscript, and it is right. For fixed b, all points which are wrong at s|b and have large value there have the same sides at the finitely many nodes s|b' with e_s(b') <= e_s(b), so they have one value c, m < c <= e_s(b). *This c does not depend on the option.* So limits produce a common value even where there was none before. One k from the infinite set is used for each m; this gives infinitely many k with c_k tending to infinity.
* *Consequence.* The common value of 2.3 is needed only at the nodes s = w^t, t finite. Any other argument for these countably many successors would do.
* *The last sentence:* a neighbourhood of a point x is given by finitely many nodes x|b, so it is a neighbourhood of some x|l. Right.
* If the set D is not in N[G], but only contained in N[G], nothing changes: D is used only through the list.

## 4. 2.5, 2.6, 2.7 completed, given 2.4 (PROVED HERE)
Let CC(D) be the statement: if D is contained in N[G] and each neighbourhood of w in Omega contains infinitely many points of D, then every x above w is in cl D. By 2.4 this holds for the sets D treated by q. *The list of tasks must include sets such as {y_v : v < delta} below, whose names are in N only as sequences.* Lemma' and 3.3 allow this, as they do not ask that D or E is in N.

**4.1 HS.** Let (y_u : u < omega1) in N[G], all different, y_u not in cl {y_v : v < u}. Put D = {y_v : v < delta}, delta = N n omega1. Let u >= delta. Then y_u is not in N[G], since otherwise u would be. Let w be its first restriction outside N[G]. A neighbourhood O of w is given by finitely many nodes of N[G], so O is in N[G], and so is {v : y_v in O}. This set contains u >= delta, so it is uncountable, and it has infinitely many members below delta. By CC(D) y_u is in cl D, a contradiction. QED (D itself is not in N[G]; the tasks allow this.) Both cases of the manuscript are covered, whatever |w| is.

**4.2 T5.** Let H, L be separated, and C, E in N[G] countable dense subsets (4.1). Let pi: X -> Omega send x to its first restriction outside N[G]. pi is defined on all of X, also at the points of N[G], since such a point x has x|b in N[G] for b < delta and x|delta outside. H and L may contain points which appear after the stage at which C and E appear; CC(C) and CC(E) hold for them too, because 20.4 of `property-B-12.md` speaks of every node above w, at whatever stage it appears. pi is continuous and onto, since the side of x at a node of N[G] depends on pi(x) only. It is injective on X n N[G]: different points of N[G] differ at a level of N[G]. *Claim: pi[H] and cl pi[L] are disjoint.* Let a in H, pi(a) in cl pi[L] = cl pi[E]. If pi(a) is a limit of pi[E], then by CC(E) a is in cl E, contained in cl L: impossible. Otherwise pi(a) = pi(e) for some e in E. Then pi(e) is in pi[H], so in cl pi[C]. If pi(e) is a limit of pi[C], then e is in cl C, contained in cl H: impossible, as e is in L. Otherwise pi(e) = pi(c) with c in C, so c = e by injectivity: impossible. The other half is symmetric. So pi[H], pi[L] are separated in the metrizable space Omega, hence contained in disjoint open sets; take preimages. QED
Thus no metrizability of X_delta is needed; Omega replaces it.

**4.3 No convergent sequences.** Let D be infinite and countable, D in N[G]. pi[D] is infinite, so it has a limit w, and the whole fibre of w, which has more than one point, is in cl D and consists of limits of D. The same for each infinite subset. QED So 2.7 is right: X is an infinite HS, T5 compactum without nontrivial convergent sequences. It is countably tight and not sequential, and not sequentially compact; A and B fail.

## 5. 5.2: CORRECT AFTER REPAIR
*Where it fails.* Hereditary separability gives only a z with q_z in the closure of the q_{z'} with *earlier* z'. These z' may all lie on the branch q_z, for example if the z form a Souslin tree. "No branch contains uncountably many of the z" does not prevent this.
**Repaired statement (PROVED HERE).** *Suppose that there is an uncountable antichain Z of nodes z with q_z above z^0 in cl H \ cl L and q'_z above z^1 in cl L \ cl H. Then the HS tree space X is not T5.* *Proof.* The two sets are separated; let U, W be disjoint and open around them. Enumerate Z in type omega1. The q_z are different, so by HS some q_z is in the closure of {q_{z'} : z' earlier}. Take a basic neighbourhood of q_z inside U; it is given by finitely many nodes on q_z. It contains some q_{z'}, z' earlier. As z' and z are incomparable, z' is not on q_z, and q_{z'}, q'_{z'} both leave q_z at the level where z' does. In these spaces the side at a node of q_z depends only on this level. So q'_{z'} is in U, and it is in W. Contradiction. QED
*If there is no Souslin tree,* an uncountable set of nodes without uncountable chains contains an uncountable antichain, so in the S rows the hypothesis of the manuscript suffices. In the T rows it does not visibly do so. The remarks on where the attempt stops are fair; I add nothing to 5.3.

## 6. (M1) and (M2)
**(M1): plausible, not proved.**
* *Joint randomness.* The usual objection, that countable supports let a condition steer infinitely many random reals into a null set, is met by the definition in 3.1. Sketch: let H be a null set of the ground stage for countably many coordinates, p a condition with initial mass pi_0 > 0. Choose a compact K disjoint from H with failure less than pi_0/2, and let f_c be the conditional measure of failing K, given the random reals before c. f is a martingale at random stages and is not changed at coding stages. So max(pi - f, 0) is again a process as in 3.1, with positive start, and p can be shrunk into K. This argument is an outline; it needs the exact definition of the order and of the limits.
* *Bounding, aleph2-chain condition:* nothing against them; CH holds at the intermediate stages, the iterands have size aleph1, and a Delta-system argument is to be expected. *Properness* is the real content: a fusion through infinitely many coding stages with random stages between them. Not in the library, and not written.
* 1.2 (all random reals first, then countable supports, collapses c) is right: a countable-support iteration of length omega1 of nontrivial posets adds a generic for the countable partial functions on omega1. It does not apply to 3.1, where random reals and codings alternate and CH holds at each stage below omega2.

**(M2) for one name: plausible.** It says that the last model has the Sacks property over the model of the random reals alone. I looked for a refutation through the Q-set argument of 1.1. The code F for Y = {u : r_{i_u}(0) = 1} would lie in a slalom S computed from the random reals with coordinates in N. For i_u outside N the bit is independent of S. This is no contradiction: S leaves both possibilities open, and the coding stage, which comes *after* i_u, chooses. The one-step fact is in the library (`BoundedQSet.codePoset_slalom`).
**(M2) as 2.3 and 2.4 need it: unproved, and as phrased it cannot be used,** because of 0.1. In the form of 2.3 above I found no refutation. The dangerous case is a perfect set of choices x(k), where x(k) decides between two points with different values at s: a condition stronger than q, which knows r_s, makes D one-sided at s. So h(k) options *each good by itself* are not enough, and any proof must use the choice of the points made in Lemma'. This is the test for a proof of (M2).

## 7. Read in Lean
Statements only: `RandomSouslin/QSet.randomPoset_not_existsQSetIn`; `BoundedQSet/Slalom.codePoset_slalom` (a slalom of the ground model for each new function, as quoted).

## 8. Verdicts
| Item | Verdict |
|---|---|
| 0 item 2 | only relative to the repaired (M2) |
| 1.1 | CORRECT (also in Lean); 1.3 CORRECT |
| 2.1, 2.2 | CORRECT |
| 2.3 Lemma | CORRECT as stated; its hypothesis is not met by the options; Lemma' replaces it |
| 2.4 | CORRECT AFTER REPAIR, given (M1) and the demand in 2.3 above |
| 2.5, 2.6 | were outlines; PROVED in section 4, given 2.4 |
| 2.7 | CORRECT, given 2.4 |
| 3.3 | outline; plausible |
| 5.2 | WRONG as argued; CORRECT with an uncountable antichain, or without Souslin trees |
| (M1) | plausible, unproved |
| (M2) | plausible for one name; for joint service unproved, and to be restated as in 2.3 above |

**What to do next:** state (M2) with the sets Z_i, for one coding stage between two random stages first; this case already contains the difficulty. No entry was added to any values file.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
