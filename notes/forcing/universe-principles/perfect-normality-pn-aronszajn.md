# (PN) is kept by specialising an Aronszajn tree: an independent proof

Subject: Theorem A of `perfect-normality-25.md`. Written 06:11 to 06:16 UTC, 23 December 2026. "16", "9" = `perfect-normality-16.md`, `-9.md`. Nothing compiled.
*How independent.* **Not blind:** I read the proof in 25, section 2, before I wrote this one. The plan is the author's: make the coordinates incomparable one after the other in further extensions with (PN), leave the generic branch in case (A), and use (PN) of the iterated poset at the end (section 6). Section 5, the treatment of the other coordinates, is a different argument from 25, 2.1 (c)-(d). Sections 3 and 4 go through 16, 2.2 and 3.2 again, with a shorter thinning. Each step was then checked again line by line.

## 0. Result, limits first
* The proof rests on **one black box**, (BB) in section 1 (9, 5.5 for tree-like orders; read in `perfect-normality-check-22.md`, section 3). I did not prove it again.
* A Lean version needs two-step iterations with (PN) and names for J; no Boolean values except in section 4.
* No counterexample exists if (BB) holds, and I found no error in the proof of 25, 2.1, 2.2.

**Theorem.** *Let P have (PN), and let P force that S is a tree on omega1 with countable levels and without uncountable chains. Then P\*Sp(S) has (PN).* Sp(S) = finite functions from S to omega which are injective on chains, ordered by extension.
The same proof works for Sp(Y), Y a name of a subset of a tree S with countable levels, if Y has no uncountable chain; S itself may have cofinal branches.

## 1. Definitions and facts used
V' is the ground model. *Nice* extension, (PN): 16, section 1. "Uncountable" families are indexed by omega1.
* **(F1)** (PN) => ccc; so omega1 is kept, and an uncountable family (q_x) has a condition forcing {x : q_x in G} uncountable. (PN) passes to P|p = {q : q <= p}.
* **(F2)** A nice extension of a nice extension is nice.
* **(BB)** *Let V'' be nice, and let (Y,<) in V'' be a strict order with a level function into omega1 such that: each level is countable; y < z implies level(y) < level(z); the predecessors of each point are a chain; there is no uncountable chain. Then some nice extension of V'' has f : Y -> omega which is injective on chains.*

Conventions: a node is an ordinal below omega1; for a P-name of a tree the level a consists of ordinals in [w·a, w·a+w), so levels are decided in V'. s|a is the predecessor of s on level a (a <= level of s). s _|_ t means incomparable. A *chain* is a set of pairwise comparable nodes.

## 2. Free families
A family (rho_x), x in J, of disjoint k-element sets rho_x = {s^1_x,...,s^k_x} is *free* if s _|_ t for s in rho_x, t in rho_y, x, y in J different.
**Lemma 1.** *Let (Y,<) be an order as in (BB), except that uncountable chains are allowed, and (rho_x), x < omega1, disjoint k-element subsets. Suppose for each m <= k the points s^m_x (x < omega1) are pairwise incomparable. Then some uncountable subfamily is free.*
Proof. By disjointness and countable levels, thin out so that for x < y all levels in rho_y are larger than all levels in rho_x. For given y and (m,l) at most one x < y has s^m_x < s^l_y: two such points would be predecessors of one point, so comparable. So y has at most k^2 earlier x with rho_x, rho_y not cross-incomparable. Colour the indices by recursion with k^2+1 colours, y different from these earlier ones. One colour class is uncountable, and it is free. QED
**Lemma 2.** *Let S have countable levels, A uncountable, L a finite set of indices, and s^l_x (x in A, l in L) nodes with s^l_x different from s^l_y for x, y different. Suppose for each l in L no uncountable B inside A has {s^l_x : x in B} a chain. Then for each N there are x_1,...,x_N in A with s^l_{x_m} _|_ s^l_{x_n} for all l in L, m ≠ n.*
Proof. Let D be a uniform ultrafilter on A. For l in L let A_l be the set of x with {y : s^l_x < s^l_y} in D. For x, x' in A_l some y is above both, so {s^l_x : x in A_l} is a chain and A_l is countable. For fixed x only countably many y have s^l_y <= s^l_x. So for x outside the A_l the set {y : s^l_x _|_ s^l_y for all l in L} is in D. Choose x_1, x_2, ... one after the other outside the A_l and in the finitely many sets of D given by the earlier ones. QED

## 3. Situations
Fix the data: P with (PN); an uncountable family (q_x), x < omega1, in P; disjoint k-element sets rho_x = {s^1_x,...,s^k_x} of nodes, k >= 1, all in V'. (S is the name of the theorem.)
**Definition.** A *situation* (R, J, a) consists of a poset R in V' with (PN), of the form (P|p)\*Q; an R-name J; a subset a of {1..k}; such that R forces: J is an uncountable subset of {x : q_x in G_P}, and
 (1) for m in a the nodes s^m_x, x in J, are pairwise incomparable in S;
 (2) for m not in a, no uncountable B inside J has {s^m_x : x in B} a chain.

Both clauses pass to uncountable subsets of J, *inside the same model*. (2) need not survive a further extension; section 5 deals with this.
**Start.** By (F1) some p forces J_0 = {x : q_x in G_P} uncountable. (P|p, J_0, empty set) is a situation. *(Here, and only here, it is used that S has no uncountable chain in the extension by P.)*
**Proposition 3 (step).** *If (R,J,a) is a situation and a ≠ {1..k}, there is a situation (R',J',a') with a' properly containing a, R' = (R|r)\*K, or a part of this below a condition.*
So after at most k steps there is a situation with a = {1..k}. By Lemma 1 in its model we may take J such that **(rho_x), x in J, is free.**

## 4. An uncountable antichain in one coordinate (16, 3.2)
**Proposition 4.** *Let R have (PN), and let Z be an R-name of a tree with countable levels (an initial part of S; only its order is used). There is r in R such that (A) (R|r)\*Z has (PN) (larger nodes are stronger), or (B) for some name E of an uncountable subset of Z, (R|r)\*Sp(E) has (PN).*
Proof. Take R separative. Suppose R\*Z has not (PN). Then there is a family (p_i,t_i), i < omega1, in V' such that **(bad)** *no nice extension has an uncountable B with lower bounds for all finite parts of {(p_i,t_i) : i in B}.* Strengthening the p_i keeps this, so t_i is a definite node.
 *t_i = t for countably many i only:* otherwise (PN) of R for these p_i gives B, and (q,t) is a lower bound. So let the t_i be different. Let r force {i : p_i in G} uncountable, and E = {t_i : p_i in G}.
 Let (q_j,g_j), j < omega1, be a family in (R|r)\*Sp(E); strengthen q_j so that g_j is a definite function with domain {t_i : i in v_j}. As q_j forces p_i into G, q_j <= p_i for i in v_j. Thin to a Delta-system of domains with one function on the root; sigma_j = the rest of the domain, all of one size n.
 By (PN) of R there are V'' nice and an uncountable B with lower bounds for finite parts of {q_j : j in B}. If n = 0 this is enough. Otherwise let W in V'' be an ultrafilter on RO(R)^{V'} containing q_j, j in B. Put s <_W t iff the value [s <_Z t] is in W. Predecessors of one point are comparable, and s <_W t implies that the level of s is smaller.
 *Y = union of the sigma_j, j in B, has no uncountable <_W-chain.* Let {t_i : i in C} be one. All p_i, i in C, are in W. For finite F in C the meet of the p_i and of the values "t_i, t_j comparable" is in W, so not 0; some q in R is below it, and (q, largest t_i) is a lower bound. This contradicts (bad) for V'' and C.
 By (BB) a nice extension of V'' has f : Y -> omega injective on <_W-chains. Thin B so that f takes the same values on the sigma_j, in a fixed enumeration of each. Then points with the same place are <_W-incomparable, and Lemma 1 gives an uncountable B' with (sigma_j), j in B', free for <_W.
 For finite F in B' the meet of the q_j and of the values [s _|_ t], s in sigma_j, t in sigma_j', j ≠ j' in F, is in W. Take q in R below it. q forces the union g of the g_j into Sp(E): two points of its domain are in one dom g_j, or q forces them incomparable. So (q,g) is a lower bound. QED

**Corollary 5.** *Let (R,J,a) be a situation, i not in a. There are r in R and K such that R' = (R|r)\*K has (PN) and one of these holds in the extension by R':*
 (I) K is trivial and some uncountable J' inside J has {s^i_x : x in J'} pairwise incomparable;
 (II) there is an uncountable antichain E in S such that for each e in E the set A_e = {x in J : s^i_x >= e} **is in the extension M by R** and is uncountable.
Proof. Work in M. If (I) fails below r, then in M: let Z = {t in S : t <= s^i_x for uncountably many x in J}. Z is closed downwards. *Each t in Z has successors in Z on every level above:* levels are countable, and s^i_x has level at least b for all but countably many x.
 *Z has no uncountable chain.* Otherwise let c be a cofinal branch of Z. By (2) only countably many s^i_x are on c. By recursion choose uncountably many x in J with s^i_x above c(b), not on c, b larger than the levels of the nodes chosen before. If an earlier s^i_x were below a later s^i_y, it would be below c(b), so on c. So these are pairwise incomparable, and (I) holds.
 Apply Proposition 4 to Z. *Case (B):* the generic function is defined on E' (density: use a new value) and is injective on chains; E = an uncountable set on which it is constant. *Case (A):* the generic branch b meets every level. For each level there is a node of Z above b(level) which is not on b, as otherwise b would be in M. Choose e_z, z < omega1, above b(d_z) and off b, d_z larger than the levels of the earlier ones. As before they are pairwise incomparable. In both cases E is inside Z, A_e is defined in M, and omega1 is kept as R' is ccc. QED

## 5. Proof of Proposition 3
Choose i not in a. In case (I) take a' = a with i added. Let (II) hold; M is the extension by R, M' the one by R'. Let L be the set of m not in a, m ≠ i, and **N = |L|+1**. Let e_z, z < omega1, be different members of E.
**5.1 Candidates.** *In M' there are x(z,n), z < omega1, n < N, in J such that*
 (a) s^i_{x(z,n)} >= e_z;
 (b) for l in L and n ≠ n': s^l_{x(z,n)} _|_ s^l_{x(z,n')}, and both nodes have the same predecessor on level z;
 (c) for z' < z all nodes of the rho_{x(z,n)} have level >= z and larger than all levels of nodes of the rho_{x(z',n')}.

Proof. Recursion on z. Let g < omega1 be a bound for z and the levels used before. The set of the x in A_{e_z} for which all nodes of rho_x have level > g is in M and is uncountable, as the rho_x are disjoint and levels are countable. It has an uncountable part A in M on which s^l_x|z is constant for each l in L. By (2) in M, Lemma 2 applies **in M** to A and L, and gives N indices. QED
*(This is the point where A_e in M is needed: in M' clause (2) may fail for l in L.)*
**5.2 One branch spoils at most one candidate.** Work in M'. *Let Z be an uncountable set of indices z, l in L, n < N, and suppose {s^l_{x(z,n)} : z in Z'} is a chain for an uncountable Z' inside Z. After thinning Z', for each n' ≠ n the nodes s^l_{x(z,n')}, z in Z', are pairwise incomparable.*
Proof. Let c be the cofinal branch generated by the chain. For z in Z' the node s^l_{x(z,n)} is on c, has level >= z, and so its predecessor on level z is c(z). By (b) c(z) <= s^l_{x(z,n')}, and s^l_{x(z,n')} is not on c, as it is incomparable with a node on c. Thin Z' so that each member z is larger than the levels of all nodes for earlier members. For z' < z in Z': if s^l_{x(z',n')} < s^l_{x(z,n')}, then, its level being less than z, it is below c(z), so on c, which is false. The reverse is impossible by the levels. QED
**5.3 Choice of the candidate.** Go through the l in L one after the other, starting with Z = omega1. If for the present Z some n < N and some uncountable Z' inside Z are as in 5.2, thin Z as there and call n = n(l) *lost*. If there are none, leave Z; then for *every* n clause (2) holds for l and the x(z,n), z in Z. Later thinnings do not disturb what was obtained.
At most |L| < N candidates are lost. Let n be one which is not lost, and J' = {x(z,n) : z in Z}, uncountable. In M':
* m in a: (1) holds, as J' is a subset of J and incomparability is absolute;
* m = i: s^i_{x(z,n)} >= e_z, and the e_z are pairwise incomparable; so (1) holds;
* l in L with n(l) defined: n ≠ n(l), so (1) holds by 5.2;
* l in L with n(l) not defined: (2) holds.

Let a' be the set of the m for which (1) was obtained. It contains a and i. The set a' depends on the generic filter; pass to the part of R' below a condition which decides it; by (F1) this keeps (PN), and it has the same form. (R',J',a') is a situation. QED

## 6. Proof of the theorem
Let (q_x,g_x), x < omega1, be a family in P\*Sp(S) in V'. Strengthen q_x so that g_x is a definite finite function. Thin to a Delta-system of the domains, with one function on the root, and rho_x = the rest of the domain, all of one size k. If k = 0, use (PN) of P for the q_x.
Let k >= 1. Section 3 gives R = (P|p)\*Q with (PN) and a name J such that R forces J uncountable, q_x in G_P for x in J, and (rho_x), x in J, free. For uncountably many x there is r_x in R forcing x in J. By (PN) of R there are a nice V'' and an uncountable B in V'' such that for each finite F in B there is r_F below all r_x, x in F.
r_F forces: q_x in G_P for x in F, and rho_x, rho_y are cross-incomparable in S for x ≠ y in F. This is a statement about the extension by P. So some q in P forces it (q in the filter G_P given by a generic filter containing r_F, deciding it), and we may take q <= q_x for x in F.
Let g be the union of the g_x, x in F. It is a function. Two comparable points of its domain lie in one dom g_x, where q_x forces different values, or in rho_x and rho_y, x ≠ y, which q excludes. So (q,g) is a lower bound of the (q_x,g_x), x in F. Hence V'' and B are as (PN) asks. QED

## 7. Where the hypotheses are used
| Hypothesis | Used in |
|---|---|
| (PN) of P | ccc (start, section 3); Proposition 4 with R=P\*...; k = 0 |
| (PN) of the *iterated* poset R | section 6, once; Proposition 4, for the next step |
| no uncountable chain in S (or Y) in the extension by P | start of section 3 only |
| countable levels | Lemmas 1, 2, 5.1, Corollary 5 |
| S closed downwards (s|z exists) | 5.1, 5.2, Corollary 5 |
| disjoint rho_x | Lemmas 1, 2, 5.1 |
| (BB), so (M), (O^<w), (T5), (T7) of the nice model | Proposition 4 (B) only |
| K itself | nowhere, except through "nice" |

*What is not used:* that S is Souslin or pruned; CH; a generic filter for R in V''; any property of "nice" besides (F1), (F2) and (BB). So the theorem holds for every class of extensions with these three properties.
**Over another ground U** (as in 25, section 3) one needs (F1), (F2), (BB) for the class "nice over U"; since (BB) speaks of nice models only, it is enough that U is nice.

## 8. Tests
* *P trivial.* The theorem says that Sp(S) has (PN) for S Aronszajn in V'. This follows directly from (BB) and Lemma 1.
* *It implies that P\*Sp(S) is ccc.* This agrees with the theorem that Sp(S) is ccc for every tree without uncountable chains (MEMORY).
* *Two coordinates tied by an automorphism:* s^2_x = h(s^1_x), h an automorphism of a Souslin tree S. In case (A) the branch b gives a new branch h[b], and one may choose the x with s^2_x on h[b] only if s^1_x is on b. The candidates avoid this: at most one of the two is on h[b], and the other leaves it at a high level.
* *S with cofinal branches after the first step* is allowed: (2) speaks only of the nodes s^l_x, x in J.
* *A poset without (PN)* (14, 8.7) is not touched, as (PN) of P is used at the start.

## 9. Suggested order for a formal proof
1. Lemma 1 and Lemma 2: pure combinatorics of an order with levels.
2. 5.2 and 5.3: combinatorics in one model. *Input:* an antichain (e_z), indices x(z,n) with (a) to (c). *Output:* n and an uncountable Z such that each coordinate has (1) or (2).
3. Corollary 5, both cases, as statements on a tree Z in M and a generic branch or a generic function.
4. Section 6 with R as a parameter: *if some R = (P|p)\*Q with (PN) forces an uncountable J inside {x : q_x in G_P} with (rho_x), x in J, free, then the family (q_x,g_x) is as in (PN).*
5. Proposition 4, with (BB) as a hypothesis.
6. The induction on the number of coordinates not in a (at most k steps).

## 10. Second look at `perfect-normality-check-33.md`, section 3 (S\* in place of cl(A_g)): CORRECT
S\* is a tree with exactly one predecessor on each lower level, its levels are countable by the countable traces ([B10] 2.1 with S4 of check 19; the count stays true in U^{P_g}), and x -> x\* keeps and reflects the order, since for y',x inside y with len(y') <= len(x) one has y' inside x. So Sp(A_g) = Sp(Y), Y a subset of S\* without uncountable chains, and the theorem above applies in its form for Y; limit levels of S\* need not be determined by the lower ones, and neither proof uses that.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
