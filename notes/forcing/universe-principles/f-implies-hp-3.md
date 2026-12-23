# Does F imply Hp? Third file: a normal form, and three further approaches

Labels as in `f-implies-hp.md` ("P1") and `f-implies-hp-2.md` ("P2"); N1, N2 as there. Proofs are PROVED HERE, with no second reader. **The question F => Hp is not settled here.**
Sigma is the Sigma-product of [0,1]^omega1, 1_c (c < omega1) is the point with value 1 at c and 0 elsewhere.

## 1. Approach (c): reflection to weight aleph1, and a normal form

**Lemma 1 (ZFC).** If Hp fails, it fails for a completely normal Corson compactum of weight aleph1, with a closed discrete set of size aleph1 which is not separated in some open subspace.
*Proof.* This is N2, Theorem 1, Step 1, which I have checked. In short: let X be open in K and not paracompact. By Gruenhage-Koszmider, Main Result (a), some closed discrete D in X, of size aleph1, is not separated. Let N be an elementary submodel of size aleph1 containing K, X, D and omega1 as a subset. Restriction to the coordinates in N is a retraction r of K onto K_N = {x in K : supp x contained in N}, of weight at most aleph1, and D is contained in K_N.
Closed subspaces of completely normal spaces are completely normal. If disjoint open G_a separated D in X n K_N, the sets X n r^{-1}(G_a) would separate D in X. A compactum of countable weight is metrizable and has no such D. QED

So the restriction to weight aleph1 changes nothing. One can reduce much further.

**Theorem 2 (normal form; ZFC).** Hp is equivalent to the statement:
 (*) if K is a compact, completely normal subset of Sigma which contains 0 and all 1_c, c < omega1, then the points 1_c have pairwise disjoint neighbourhoods in K \ {0}.
*Proof.* Hp => (*): the only accumulation point of the 1_c is 0, so they form a closed discrete subset of K \ {0}. If this space is paracompact, they are separated.
(*) => Hp: suppose that Hp fails, and take K, X, D = {d_b : b < omega1} from Lemma 1. Let F0 = K \ X. It is not empty, since X is not compact.
*Step 1: F0 becomes a point.* Let K1 be the quotient of K in which F0 is one point p. The quotient map is closed. Closed continuous images of completely normal spaces are completely normal. K1 is Corson, since continuous images of Corson compacta are Corson (Gul'ko; Michael and Rudin; PUBLISHED, statement seen in later papers only, for instance arXiv 2107.02513). Its weight is at most aleph1. X is K1 \ {p}, and D is not separated in it.
*Step 2: p becomes 0.* Let K1 be contained in Sigma. Replace each coordinate x by the two coordinates max(x - p(x),0) and max(p(x) - x,0), where p(x) is the coordinate of p. This is an embedding; supports stay countable, as p has countable support; and p is sent to 0.
*Step 3: disjoint supports.* Let (M_e) and r_e be as in P1, section 1, for K1. By P1, Lemma 3 (i), r_e(d_b) is not in X, so r_e(d_b) = 0, for almost all e and all b >= e. So there is a club C, containing 0, with supp d_b contained in [g,g') whenever g < g' are successive in C and g <= b < g'. Divide D into countably many sets, each with at most one point for each block [g,g'). One of them, {d_b : b in S}, is not separated, since otherwise D would be (P1, Lemma 8, last part). S is uncountable, and the supports of the d_b, b in S, are pairwise disjoint.
*Step 4: one coordinate for each tip.* As d_b is not 0, choose x_b with d_b(x_b) > 0. Let f : K1 -> [0,1]^S, f(z)(b) = min(z(x_b)/d_b(x_b), 1). Then f(0) = 0 and f(d_b) = 1_b, because the supports are disjoint. K2 = f[K1] is compact, contained in the Sigma-product, and completely normal as a closed image.
If the 1_b had pairwise disjoint neighbourhoods in K2 \ {0}, open there, their preimages would be pairwise disjoint open neighbourhoods of the d_b in K1 \ f^{-1}(0), an open subset of X. So D would be separated. Hence K2 contradicts (*), after S is identified with omega1. QED

**Reformulation.** For K as in (*), the 1_c are separated iff omega1 is a countable union of sets S_n, for each of which there are finite sets F_c not containing c (c in S_n) such that no z in K satisfies, for two different c, c' in S_n: z(c), z(c') > 1 - 1/n and z < 1/n on F_c and on F_c'.
*Proof.* The sets {z : z(c) > 1 - 1/n, z < 1/n on F} form a base at 1_c. A closed discrete set which is a countable union of separated sets is separated in a normal space. QED
If all coordinates have only the values 0 and 1, K is a compact family of countable subsets of omega1 containing the empty set and all singletons. Then normality of K \ {0} at the tips says: *for each T there are finite F_c (c not in F_c) such that for each A in K the set {c in A : F_c n A empty} is contained in T or disjoint from T.* Separation says: *there are finite F_c such that this set has at most one element for each A in K.*
F enters through the **functions k_c on {z in K : z(c) > 1/2} \ {1_c} with values in omega which are bounded on compact sets**: for all such choices there is p : omega1 -> omega with no z in the domain of k_c and of k_c' for which k_c(z) >= p(c) and k_c'(z) >= p(c') (c =/= c'). (Same proof as P1, Lemma 11.)

*The witnesses of P2 in the normal form.* 1_c is the limit of points w_n in K which agree with 1_{c_n} below delta(c_n), where c_n < e <= c increases to e. So w_n = 1_{c_n} + u_n, with u_n supported above delta(c_n) and converging to 1_c.

*Where (c) stops.* Weight aleph1 is no restriction, so it gives no easier case. In the normal form the tips and their neighbourhoods are explicit, and all difficulty is in the points z with infinitely many large coordinates. With b = aleph1 and r_x : omega -> omega as in P1, section 7, the functions k^n_c(z) = min over x =/= c of max(r_x(n), 1/z(x)), taken together with 1/(1 - z(c)), are bounded on compact sets.
So F gives p_n(c). But the coordinate x at which the minimum is taken may change with n if z has infinitely many nonzero coordinates, and then no countable set of coordinates is found, as in P1, section 7.

## 2. Approach (a): the weak diamond modulo the filter G, with delta guessed as well

Let G be the normal filter of P2, Theorem 3, for a counterexample under F, and Phi(G) the statement: for each R from functions of countable length to 2 there is h : omega1 -> 2 such that for each g : omega1 -> omega1 the set {e : R(g|e) = h(e)} is G-positive. A pair (T,delta) is coded by one g, so delta is guessed together with T. A version which needs one e only is
 Phi1(G): the same, with "there is e in Y_g with R(g|e) = h(e)", where Y_g is a set in G depending on g, given in advance. (g may also code a club.)
Phi(G) implies Phi1(G), since a G-positive set meets each set of G. For the contradiction in P2, section 5 (ii), Phi1(G) with Y_g = Act(delta_T) is enough, if the tops are independent of delta.

**Proposition 3 (ZFC).** If F holds and Hp fails, then for the filter G of the counterexample **Phi(G) is false, and so is Phi1(G) for a suitable choice of the Y_g**.
*Proof.* Let E0 be the set of e such that d_b is in cl V_e for some b >= e, and fix one such b = c(e) for each e in E0. If delta(b) is so large that A_b^delta is contained in {o_b > 0}, for all b, then Act(delta) is contained in E0. So E0 is in G. By the proof of N2, Theorem 4 (i), there are data (E0,c,Z) for UC in which the colour of e is that of the tip c(e), after E0 is restricted to a club. Let R(r|e) = 1 iff r(c(e,m)) is in Z(e,m) for almost all m.
Given h, let T = {e in E0 : h(e) = 0}. UC gives r and a club C_r such that for e in E0 n C_r: R(r|e) = 1 iff e is in T iff h(e) = 0. So the set {e : R(r|e) = h(e)} misses E0 n C_r, a member of G. For Phi1(G) let g code r together with a club C', let R ignore C', and put Y_g = E0 n C'. For the given h, the g which codes r and C_r has no e in Y_g with R(g|e) = h(e). So Phi1(G) fails for these Y_g. QED

*Where (a) stops.* Here is a definite obstacle for the method: no form of the weak diamond on a set which belongs to G can be used, whether delta is guessed or not, because the counterexample itself refutes it. This is so under CH too. CH gives the weak diamond on omega1, so only the following.

**Corollary 4.** Assume 2^omega < 2^aleph1. In a counterexample to Hp (with or without F), E0 is not in the dual filter of the ideal of small sets of Devlin and Shelah; so omega1 \ E0 is stationary, and the tips have no approximations from below at stationarily many heights.
*Proof.* By Proposition 3's proof (which uses F only to have G) the weak diamond fails on E0, so E0 is small. By Devlin and Shelah (recalled, not read here) the small sets form a normal ideal, which is proper if 2^omega < 2^aleph1. So the complement of E0 is not small, hence stationary. QED
So under CH, F would have to be used at the heights in E0, and it was not possible to transfer the weak diamond from the complement of E0 to E0.

## 3. Approach (b): first countable subspaces, preimages and quotients

**Quotients.** Let q : X -> Y be perfect and onto. The point q(d) has countable character in Y iff q^{-1}(q(d)) is a compact G_delta set in X (a compact G_delta in a locally compact space has a countable base of neighbourhoods, and perfect maps carry such bases in both directions). So a quotient which is first countable at the tips, with different tips not identified, is the same as a family of pairwise disjoint compact G_delta sets A_b containing d_b, to be collapsed.
The images of the tips are closed discrete in Y, so the family is discrete, and F separates it. *Stops:* so under F no such quotient exists for an unseparated D. P2, Theorem 2, gives the reason: the A_b accumulate at tips.

**Perfect preimages.** Let q : Y -> X be perfect and onto, with Y normal and first countable. The fibres over D form a discrete family of compact sets which is not separated, while by F every set consisting of one point from each fibre is separated (also every closed discrete set with finitely many points in each fibre). *Stops* at passing from points to fibres. Even if the fibres M_b are metrizable, with countable dense sets {m_b^i : i < omega}, F gives for each i neighbourhoods of the m_b^i, but the radii may tend to 0 with i, and finitely many i need not cover M_b. A fibre over a tip of uncountable character is not a G_delta set, so its neighbourhoods are not given by countably many choices.
I also have no argument that such a Y exists and is normal: normality need not pass to perfect preimages.

**Proposition 5 (subspaces; ZFC).** Assume F, X normal and open in a Corson compactum, D = {d_b : b < omega1} closed discrete in X. Let P be a subset of X such that each d_b has a neighbourhood containing only countably many points of P. Then D is separated in D u P: there are open G_b in X containing d_b such that no point of P is in two of them.
*Proof.* Let O_b be a neighbourhood of d_b with O_b n D = {d_b} and O_b n P countable. The points of O_b n (P u D) have supports in one countable set, so this space is metrizable and d_b has a countable base (W_k)_k in it. Put N(b,k) = W_k, a decreasing base. These sets form an omega-system, and it is normalised because X is normal. By F it is separated. QED
So **no subspace that is first countable at the tips in this way witnesses that D is not separated.** *Stops* there: for a counterexample under F, each set P which approximates the tips in the sense of the stationary reduction for all choices of neighbourhoods has uncountably many points near uncountably many tips.

## 4. One more attempt in the normal form (sets)

Let K be a compact family of countable subsets of omega1 as after Theorem 2, and Z_c = {A in K : min A = c}. K \ {empty set} is the disjoint union of the Z_c. *Idea:* c has a countable set of predecessors, with an enumeration i_c, and k_c(A) = min i_c[A n c] measures how soon A is caught below c. If F could be applied to these functions, one would get finite F_c contained in c such that each A has at most one member c > min A with F_c n A empty.
Then every member of A would be joined to min A or to this one c by a finite descending path x -> x' in F_x n A, and only the pairs (min A, c) would have to be treated further.
*Stops:* k_c is not bounded on compact sets which do not contain {c}. The sets A containing c and a fixed x > c, with k_c(A) tending to infinity, converge to members of Z_c containing x. So F cannot be applied to k_c alone. It can be applied to min(k_c(A), min over x in A, x > c, of r(x)) for any r : omega1 -> omega, but then the upper members of A enter again.
In the language of P2: F applies to the k_c iff the Z_c can be normalised, and Theorem 2 of P2 says that such sets accumulate at tips.

## 5. Log (UTC, `date`, 23 December 2026)

The approaches were thought about together after the message arrived; the last stamp before is 01:29:19.
* 01:29:19 - 01:31:39: first (a), then (b), then (c); no separate stamps. Result: Proposition 3, the statement on quotients, the normal form.
* 01:31:39 - 01:31:48: search for the theorem on continuous images.
* 01:31:48 - 01:33:12: writing of sections 1 to 3; Proposition 5 and Corollary 4.
* 01:33:12 - closing stamp below: correction of the proof of Proposition 3; section 4.

*Sum for the side F => Hp.* P1: 00:59:08 - 01:16:41, about 17 and a half minutes (this includes writing). P2: 01:20:15 - 01:29:19, about 9 minutes. This file: from 01:29:19. Together with the closing stamp this is about 31 minutes over the three files. The three approaches (a), (b), (c) have no separate intervals of their own.

*Literature.* One search, for the theorem on continuous images. None on the question itself.

*This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.*

Closing stamp: Wed Dec 23 01:34:02 UTC 2026
