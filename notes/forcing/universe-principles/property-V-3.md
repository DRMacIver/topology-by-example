# Property V, third file: V does not refute Q-sets

**Result. PROVED HERE (not refereed).** Over GCH there is a finite-support iteration of length omega2 of sigma-centred posets after which V holds, there is an uncountable Q-set,
c = 2^aleph1 = aleph2, cov(M) = aleph2 and non(M) = aleph1. So the rule "V => no uncountable Q-set" is false, already in cell 8 (Q row with a Souslin tree).

## Log
* 01:54:13 start (date). Approach: replace the countable-support iterations of property-V-2.md by a finite-support iteration, and look at 1.7(f) there again.
* The proof below was found on the first approach. The text was finished at 01:55:30 (date). So side (a) was settled and side (b), "a Q-set refutes V", is refuted by the same model; it was not attempted separately.

## 0. Why the obstacle of property-V-2.md 1.7(f) goes away
There, conditions outside N_i put demands on reals q_b with q_b not in N_i. In a finite-support iteration a condition makes only finitely many such demands. If the reals q_b come from one fixed set Q of size aleph1 in the ground model, pigeonhole over aleph2 stages fixes the demands.
What is then needed is an infinite set almost contained in aleph1 many sets, given by an open relation on powers of Q. That is a gamma-set property of Q, and it can be added by posets of the same kind as the coding posets.

## 1. The iteration
Assume CH and 2^aleph1 = aleph2 in V. Fix a set Q of aleph1 elements of 2^omega. Let E be the disjoint union, over c in omega and k >= 1, of copies {c} x (2^omega)^k. Fix its countable base of sets {c} x B_1 x ... x B_k with B_j clopen. Let Pi be the set of all (c,z) in E with z in Q^k. Pi has size aleph1.

**The poset R(Z,O).** Let Z be a subset of Pi and O = (O_n) a sequence of open subsets of E such that

    (*)  for every finite F ⊆ Z, F ⊆ O_n for infinitely many n.

Conditions are pairs (s,F) of finite sets s ⊆ omega, F ⊆ Z. Let (s',F') <= (s,F) if s ⊆ s', F ⊆ F', and F ⊆ O_n for all n in s' \ s. Conditions with the same s are compatible, so R(Z,O) is sigma-centred.
By (*) the generic set m (the union of the s) is infinite. Each e in Z is in O_n for almost all n in m.

**The iteration P.** It has finite support and length omega2. At stage a the iterand is Cohen forcing (finite partial functions from omega to omega), or R(Z_a,O_a) for names Z_a, O_a forced to satisfy (*).
The first omega1 iterands are Cohen, and Cohen iterands occur cofinally. By bookkeeping, every pair (Z,O) in V[G] with (*) is used at some stage after it appears. This is possible: a bounded stage has a dense set of size aleph1 and is ccc, so it satisfies CH and 2^aleph1 = aleph2.
P is ccc, even Knaster, and c = 2^aleph1 = aleph2 in V[G]. Every set of aleph1 reals, and every subset of Pi, lies in some V[G_a], a < omega2.

**Determined conditions.** As Pi is in V, the conditions p for which every p(a) is an actual finite object of V are dense (induction on the support). Only these are used from now on. For an R-coordinate write p(a) = (s^p_a, F^p_a); then p|a forces F^p_a ⊆ Z_a.
We have p' <= p if and only if supp(p) ⊆ supp(p') and, for a in supp(p): at Cohen coordinates p'(a) extends p(a); at R-coordinates s^p_a ⊆ s^{p'}_a, F^p_a ⊆ F^{p'}_a, and p'|a forces F^p_a ⊆ O_{a,n} for each n in s^{p'}_a \ s^p_a.

**Q becomes a Q-set.** Let Y ⊆ Q in V[G]. Let (C_n) list the clopen subsets of 2^omega, each infinitely often. Use the pair Z = {(0,q) : q in Y}, O_n = {0} x C_n; (*) holds. Let m be the generic set of a stage which uses it.
Each q in Y is in C_n for almost all n in m. If q is in Q \ Y, a condition (s,F) and k are given, choose n > k with F ⊆ {0} x C_n and q not in C_n, and add n to s. So q is outside C_n for infinitely many n in m.
Hence Y = Q cap (union over k of the intersection of the C_n, n in m, n > k), a relative F_sigma.

## 2. The amalgamation lemma
Let N be a countable elementary submodel of some H(theta) with P, E in N, and S = N cap omega2. Let r be in P, possibly outside N, and let i <= omega2.
Say that r' in P cap N **strongly meets** r above i if for every a in S cap supp(r) with a >= i: a is in supp(r'); at a Cohen coordinate r'(a) extends r(a); at an R-coordinate s^r_a ⊆ s^{r'}_a, and for every n in s^{r'}_a \ s^r_a and every e in F^r_a there is a basic open B containing e such that r'|a forces B ⊆ O_{a,n}.

**(2a)** Let r be in G and r_0 in G cap N. Then some r' <= r_0 in G cap N strongly meets r above 0.
*Proof.* By the ccc, G meets every dense set of N in an element of N. First choose r' <= r_0 in G cap N with a in supp(r'), r'(a) extending r(a) (Cohen case) and s^r_a ⊆ s^{r'}_a (R case) for the finitely many a in S cap supp(r). This is possible: s^r_a is a finite subset of m_a, and for each n the conditions which put n into s_a or force n not in m_a are dense and definable in N.
Now treat the R-coordinates among them from the largest a_k down to the smallest. At a = a_j, let n be in s^{r'}_a \ s^r_a and e in F^r_a. As r is in G and n is in m_a \ s^r_a, e is in O_{a,n} in V[G]. So some basic B containing e is contained in O_{a,n}, and this is forced by an element of G_a cap N.
Choose u in G_a cap N, u <= r'|a, forcing this for all the finitely many pairs (n,e). Replace r' by u followed by r' on [a,omega2). It is again in G cap N. Its values at coordinates >= a are unchanged, so what was arranged at larger coordinates remains, as restrictions only became stronger. After the smallest coordinate r' strongly meets r. QED

**(2b)** Let r be in P, let r' in P cap N strongly meet r above i, and let g in P_i be below r|i and r'|i. Then there is q <= r, r' with q|i = g.
*Proof.* Let q(a) for a >= i be r(a) or r'(a) if only one of them is defined, r'(a) if both are and the coordinate is Cohen, and (s^{r'}_a, F^r_a u F^{r'}_a) if both are and it is an R-coordinate. By induction on a, q|a is a condition below r|a and r'|a. So it forces both finite sets to be contained in Z_a, and q(a) is legitimate.
q(a) <= r'(a), as no element is added to s^{r'}_a. q(a) <= r(a), as r'|a forces F^r_a ⊆ O_{a,n} for each n in s^{r'}_a \ s^r_a. QED

## 3. Cardinal invariants
**non(M) = aleph1.** Let c_x (x < omega1) be the first Cohen reals. They form a nonmeager set. Otherwise all of them lie in one meager set, the union of closed nowhere dense K_0, K_1, ... . Let N contain a name for the sequence, and let x be in omega1 \ N. Some r in G forces c_x in K_j for some j. Extend r in G so that x is in supp(r), and let t = r(x).
Some r_0 in G cap N decides a finite sequence u extending t with [u] disjoint from K_j. (If t is not an initial segment, first strengthen r in G so that it is.) By (2a) and (2b) with i = 0 there are r' <= r_0 and q <= r, r'. As x is not in N, it is not in supp(r'), so q(x) = t. Put q(x) = u instead. Later coordinates of q stay legitimate, because the new q|a is still below r|a and r'|a.
The new q is below r, and it forces c_x in [u], hence not in K_j. Contradiction.
**Consequences.** s, b <= non(M) = aleph1, so s = b = t = aleph1. cov(M) = d = aleph2, since every set of aleph1 meager sets is coded at a bounded stage and Cohen reals are added later. So this is cell 8. As cov(M) > aleph1 = the size of some uncountable set of reals, the Borel conjecture fails, and [0,1] is not a union of aleph1 disjoint closed sets of the kind in Pa. MA(aleph1) fails.
The first Cohen real adds a Souslin tree, and the rest of the iteration is Knaster, so the tree stays Souslin. So SH fails.

## 4. V holds
Suppose X in V[G] is a separable sequentially compact compactum with more than c points. Identify a countable dense subset D with omega. For x in X let L(x) be the filter on omega generated by the traces of neighbourhoods of x.

**4.1 Choice of points and names.** There is x in X \ D such that for each i < omega2 there is y_i != x with L(y_i) and L(x) containing the same sets of V[G_i]. Otherwise x -> (i, L(x) cap V[G_i]), for a suitable i depending on x, would be injective on X \ D into a set of size 2^aleph1 = c.
L(x) contains all cofinite sets, so its members are infinite. Choose A_i in L(x) and B_i in L(y_i) with disjoint closures. Fix in V names for A_i, B_i (below a condition of G which forces the above; suppress it).
In V choose for each i of cofinality omega1 a countable elementary N_i containing P, E, Q, i and the names of A_i, B_i. Let S_i = N_i cap omega2. S_i cap i is bounded in i. By Fodor's lemma and CH there are h < omega2, a countable R ⊆ h and a set T of size aleph2 with, for i < i' in T: h <= i, S_i cap i = R, S_i ⊆ i',
and an isomorphism of N_i onto N_{i'} taking P, E, Q, i and the names of A_i, B_i to P, E, Q, i' and the names of A_{i'}, B_{i'}. It is the identity on N_i cap omega1, on reals, on hereditarily finite sets and on R, since R is an initial segment of S_i. Every element of Pi cap N_i is coded by a natural number and a tuple of reals, so it is fixed as well.
Hence, for r' in P cap N_i with image r'', r'|i = r''|i, with support in R.

**4.2 Patterns.** Let r be in P and i in T. The part of r on S_i above i is described by a finite set of coordinates a >= i in S_i, the values r(a) at Cohen coordinates, the s^r_a, and the F^r_a ⊆ Pi. Listing all coordinates of the members of all F^r_a in one tuple z in Q^k (k >= 1, add an element of Q if necessary), this is given by z and a finite pattern over N_i.
Using the isomorphisms there are countably many patterns, the same for all i in T. Number them by c in omega, with k determined by c. So the description of r at i is a point e = e_i(r) = (c,z) of Pi.
For *any* z in (2^omega)^k, (c,z) describes in the same way finite demands at coordinates of S_i, and "r' strongly meets (c,z)" makes sense for r' in P cap N_i. For numbers c that are not patterns of tuples of length k, no r' does.
Let i in T and define, for n in omega,

    A*(e) = {n : some r' in P cap N_i with r'|i in G_i strongly meets e and forces n in A_i},   B*(e) likewise with B_i,
    O_n = {e in E : n is in A*(e) and n is in B*(e)}.

 - These do not depend on i in T, by the isomorphisms, and r'|i = r'|h. So O = (O_n) is in V[G_h].
 - O_n is open: if r' strongly meets (c,z), the finitely many basic sets B used for its demands also serve for all tuples near z.

**4.3 Claim 1.** If r is in G, then A_i ⊆ A*(e_i(r)) and B_i ⊆ B*(e_i(r)).
*Proof.* Let n be in A_i. Some r_0 in G cap N_i forces this. By (2a) some r' <= r_0 in G cap N_i strongly meets r, so n is in A*(e_i(r)). QED

**4.4 The set M0.** Let Z be the set of e in Pi such that for some i in T some r in G has e_i(r) = e. For e in Z: A*(e) contains A_i, so it is in L(x). B*(e) contains B_i, so it is in L(y_i). It lies in V[G_h] ⊆ V[G_i], so it is in L(x) too.
Hence for finite F ⊆ Z the set {n : F ⊆ O_n} is in L(x), so it is infinite. This is (*). Some stage uses (Z,O), and its generic set M0 is infinite, with M0 almost contained in A*(e) cap B*(e) for every e in Z.

**4.5 Claim 2.** Let M ⊆ M0 be infinite, M in V[G_d]. Then for every i in T with i >= d, M meets A_i and B_i in infinite sets.
*Proof.* Suppose M cap A_i ⊆ j. Some r in G forces this for a P_d-name of M. Let e = e_i(r), which is in Z. So M is almost contained in A*(e), and there is n >= j in M cap A*(e). Let r' in P cap N_i witness this: r'|i is in G_i, r' strongly meets r above i, and r' forces n in A_i.
As r|i and r'|i are in G_i, there is g in G_i below both which forces n in M (d <= i). By (2b) there is q <= r, r' with q|i = g. So q forces n in M cap A_i, although q <= r and n >= j. Contradiction. The same proof works for B_i. QED

**4.6 End.** By sequential compactness, some infinite M ⊆ M0 has (d_n)_{n in M} convergent, where d_n is the n-th point of D. M is in some V[G_d]. For i in T above d, infinitely many d_n (n in M) are in A_i and infinitely many in B_i, so the limit is in the closures of both. These are disjoint. Contradiction. So V holds. QED

## 5. Where the hypotheses enter
* CH in the ground is used for T, and with it the known model of not V in the same row (`nsv-qset-cohen-tree` in values-compactness.yaml, recorded with TT, which comes from an inner model with t >= aleph2) is no contradiction.
* The argument does not apply to all sigma-centred posets of size aleph1. There F^r_a would consist of reals that appear at stage a, not of points of one fixed set, and 4.4 would need pseudointersections indexed by aleph2 different sets of reals. This is as it must be: MA(aleph1) for sigma-centred posets with c = aleph2 gives t = c, hence not V.
* The iterands are of the kind that make every open cover of Z of type (*) have a subsequence covering each point almost always (the gamma-property of Gerlits and Nagy, named from memory; nothing about it is used).

## 6. Consequences
* The rule "V => no uncountable Q-set" is refuted, and also "V and cov(M) > aleph1 => no uncountable Q-set". Section 1.7(f) and the last GUESS of 1.8 in property-V-2.md concern countable-support iterations and are not contradicted. The statement in 1.12(2) there, that V in the Q rows is the same question as the rule, was wrong: a Q-set with V in cell 8 does not give V in the other Q rows.
* The values of V in the Q rows of 1, 6, 9, 10, 11, 11P, 12, 12P stay undecided. All but cell 1 have cov(M) = aleph1, which this iteration cannot give. Next to try there: aleph1 further random or Cohen reals destroy Q-sets, so a countable-support version of section 4 is needed.
* The Q row of cell 8 without Souslin trees is not treated here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
