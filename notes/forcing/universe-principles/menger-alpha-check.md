# Referee report on menger-alpha.md

Every proof was reconstructed on paper; nothing was built in Lean. Section numbers are those of the manuscript.
Verdicts: CORRECT, REPAIR (correct after the stated repair), GAP, FALSE.

## 1. Error: MA* fails in Model 6b (2.9 and the table say it holds)

2.9 treats 6b as a finite-support iteration of sigma-centred posets over CH. It is not one.
`exists_ctm_model6b_st_ma_sigma_centred_nsv` (Forcing/Examples/SuslinNSVModel.lean:4720) forces over M1 = L[c], c Cohen, with
Q = the finite-support product of the posets P(A,C), over C a club of L (each with omega copies), and only then with the
sigma-centred iteration P2. There are aleph2 clubs, so CH already fails after Q, and the factors are not sigma-centred
over the intermediate CH models. This is not just a gap in the proof: the value is F.

*Notation.* A is the increasing omega1-tower. A triple is (xi,alpha,k), xi<alpha<omega1, with u = A_alpha \ A_xi \ k. It is allowed
for C if (xi,alpha] misses C. A condition of P(A,C) is a pair (F0,F1) of finite sets of allowed triples with union u(F0) disjoint from
union u(F1). A real z *separates* it if z contains u(F0) and misses u(F1).
Let N be elementary of size aleph1, closed under countable sequences, and V_N = M1[G cap N]. CH holds in V_N. Choose N_delta increasing
(delta<omega2) so that every real is in some V_delta = V_{N_delta}.

*Lemma.* Let C be a club of L with C \ C0 countable for each club C0 of L in N. Then for q in P(A,C) no countable family X in V_N separates every
p <= q in P(A,C).
Proof. Suppose X does. By elementarity of N[G] (q and X are in it), for every club C0 of L some club C' of L with C' \ C0 countable
also has q in P(A,C') and all p <= q in P(A,C') separated by X.
Claim: for some g* < omega1, every pair p with all ordinals above g*, disjoint, and compatible with q (no restriction from a club) has
q u p separated by X. If not, for each g there is a bad p_g with ordinals in (g,h(g)). By ccc some club C0 of L is closed under h. Take C' for this C0, and
g in C' so large that C' beyond g lies in C0. The next point of C' is above h(g), so p_g is allowed for C', and q u p_g is not separated. Contradiction.
Now fix xi0 above g* and the ordinals of q. For alpha>xi0 let p_alpha = ({(xi0,alpha,k)},{(alpha,alpha+1,k)}), k = k_alpha large enough to be compatible
with q (u(q) is almost contained in A_xi0). One X_n separates p_alpha for uncountably many alpha. For two of them, alpha<beta, X_n almost contains A_beta \ A_xi0 and
almost misses A_{alpha+1} \ A_alpha. But this last set is infinite and almost contained in A_beta \ A_xi0. Contradiction. QED

*MA\* fails.* For a sequence a let rho(a) be the least delta with a in V_delta, and F(a) = all functions in V_{rho(a)}; it has size aleph1.
Given d in V_delta, choose C as in the Lemma for N_delta (a diagonal intersection), and let x be the union of the sets u(F0) over (F0,F1) in the generic
filter of the factor (C,0). C is not in N_delta, so this filter is generic over V_delta.
* a not in V_delta: then d is in F(a), and b = d defeats a.
* a in V_delta: by the Lemma the p in P(A,C) separated by only finitely many a_n are dense. Take such a p in the filter. x separates p, so x and a_n
  differ below b(n), the least place where a_n fails to separate p, plus 1, for almost all n. This b is in V_{rho(a)}. Change finitely many values
  (make b(n) >= d(n) if x = a_n). Then b in F(a) defeats a.

*Consequences.* Table entry 6b, MA*: T becomes F. Mp and Al in 6b do not change (b=d=c; t=b). No rule of section 5 is contradicted, but the
table did not detect this either. Models 7a and 6b both have MA(sigma-centred), c = 2^aleph1 = aleph2 and a Souslin tree. So **these three hypotheses do not decide MA***.
2.9 is right for 7a (over L) and 7b (over L[Add(omega1,aleph3)], iterands M(U) x D): I checked both constructions.

## 2. Verdict per result

| Result | Verdict | Remarks |
|---|---|---|
| 2.1 MR <=> r=aleph1 | CORRECT | Exact in Lean (contained or disjoint); equal to the usual definition after closing under finite changes. |
| 2.2 MG <=> g>aleph1 | CORRECT | Lean's hypothesis asks for exact inclusion of [n,f(n)], its conclusion only for almost inclusion. Both directions respect this. |
| 2.3 g<=d | CORRECT | |
| 2.4 criterion for g=aleph1 | CORRECT | Also survives the final Souslin tree used for the realised rows of 9b and 9d (no new reals). |
| 2.5 u<g and c=aleph2 | CORRECT given citations | b=u needs only Shelah: u<g<=b^+ gives u<=b<=r<=u. |
| 2.6 MA* => d>aleph1 | CORRECT | Make the dominating family dominate everywhere. |
| 2.7 c=aleph2, cov(N)>aleph1 => not MA* | CORRECT | |
| 2.8 MA* in 2, 3, 5b | CORRECT | |
| 2.9 MA* in 7a, 7b | CORRECT | Compactness argument is sound. |
| 2.9 MA* in 6b | FALSE | Section 1. |
| 2.10 MA* in 11, 11a | CORRECT | Laver's lemma is quoted, in the form needed, as Lemma 3.3 of Miller-Tsaban 0910.4063 (read). |
| 2.11 MG in 11, 11a | REPAIR | Citation not needed: section 3(a). |
| 2.11 MR in B, B1 | CORRECT given citation | Sacks preservation of P-points only seen quoted as standard. |
| 2.12 all parts | CORRECT | Rank argument, successor and both limit cases checked. The poset is the tree version of Hechler forcing, as in the notes. |
| 3 Mp | CORRECT | One overstatement: section 3(b). |
| 4.1, 4.2 | CORRECT | Lean's alpha_1, alpha_2 are the standard ones (infinite countable sets; almost contained, infinite intersection). No separation axiom is assumed; the space of 4.1 is Hausdorff and zero-dimensional anyway. |
| 4.3 | REPAIR | Section 3(c). |
| 4.4 | CORRECT | Two details: take the scale strictly increasing mod finite; F_i must also contain the finite part of A_i above f_{beta0}. |
| 4.5 s>=b => not Al | REPAIR (minor) | Section 3(d). The result stands. |
| 4.5 cov(N)>=b part | CORRECT | Details in 3(e). |
| 4.6, 4.7 | CORRECT | For b=c, Al <=> HS. HS asks for *hitting* subfamilies of size <b, so this is not SH. |
| 4.8, 4.9 | CORRECT | |
| 5 rules | CORRECT | All consistent with every model value and the 101 rows (section 5). |
| 6 | REPAIR (cell 5 plain S) | Section 3(f). |

## 3. Repairs

(a) **g>aleph1 in the Laver model, proved directly.** Given aleph1 groupwise dense families, reflect them to a stage alpha of cofinality omega1 where they are groupwise dense.
Let p be a Laver tree there and G one of them. Choose an interval partition whose k-th interval meets the successor sets of the first k nodes above the stem. Some
A in G is a union of infinitely many intervals and so meets every successor set in an infinite set. Thin p to successors in A. The result forces the range of the next Laver real to be almost contained in A.
By density that range is in all the families. With c = aleph2, g = c. So MG in 11, 11a is PROVED.

(b) "MR + MG => MA* would answer the published question": it would answer it when c = aleph2. The question as printed assumes only u<g.

(c) 4.3, case t=b. "next(T_xi,.) not dominated by the xi-th function of an *unbounded* family" does not make the tower unbounded. The case b<d is covered separately, so
assume b=d and use a *dominating* family f_xi. If g bounded all next(T_xi,.), take f_xi >=* g; contradiction.

(d) 4.5. If P dominates P0 then P_j contains some P0_l, but possibly with l = j - const, so agreement up to |tau_l| can be one digit short of |tau_j|.
Choose P0 with agreement up to |tau_l|+1. Then almost every j works. The rest is right: E_P is omega-hitting over d partitions; fewer than s partitions leave an infinite X on which
the tau_j converge to z_P; a z different from all z_P gives {z|n : n in X} almost disjoint from every E_P. With s=b=d, 4.4 applies, and b<d is 4.3.

(e) For fewer than b sets B with functions g_B, choose k_i with g_B(k_i) >= 2^i for almost all i (dominate fewer than b functions), then select at random from I_{k_i}.
For omega-hitting, take Q whose j-th block contains at least j/2 numbers k with A_i meeting I_k, for each i and almost all j. The blocks are independent with success probability bounded below. Assume b=d; otherwise use 4.3.

(f) The realised model for cell 5 plain S ends by forcing with the tree S. SH survives: S adds no reals, so reflect H to the reals of V_alpha and apply tameness of the iteration
between alpha and omega2 over V_alpha.

(g) Model 3: "cov(M)=c" needs an argument, as only aleph_omega Cohen reals are added and c = aleph_{omega+1}. Let F be the union of families F_n of size aleph_n, with F_n in V[G_{S_n}], |S_n| <= aleph_n. Fix a partition of omega into infinite
K_n in V and let g on K_n be a Cohen real over V[G_{S_n}]. Then g agrees infinitely often with each member of F, so cov(M)>aleph_omega.

## 4. Publications

| Used for | What I read | Supports the use? |
|---|---|---|
| d<=r => not Mp | Szewczak-Tsaban 1603.03361, Thms 2.7, 3.2, 3.3 with proofs | Yes, singular d included |
| add(Menger)<d => not Mp; Blass-Shelah model | Szewczak-Tsaban-Zdomskyy 1903.03170, Thm 2.14, Lemma 2.15, Lemma 2.17, Thm 2.16 | Yes. Problem 4.3 repeats the u<g question |
| Unbounded tower | Miller-Tsaban 0910.4063, Lemma 2.2, Prop. 2.4, Cor. 4.3 (quoting Nyikos) | Yes. Their Lemma 3.1 has the analogous t, cov(N) < b |
| Laver's lemma | the same, Lemma 3.3; Miller version Zdomskyy 1806.10385, Lemma 2.4 | Yes |
| g<=b^+ | Shelah math/0612353, statement | Yes |
| r<d => r=u (Aubrey) | only as quoted by later papers (r >= min{u,d}) | Yes, second-hand |
| u<g => g=d=c (Blass 1990) | abstract only, through a search summary | Yes. The abstract is reported as saying b<u, which cannot be right (Miller model has u=aleph1); 2.5 does not need it |
| Judah-Shelah, s=aleph1 | statement quoted in 2007.13500: over CH, finite-support iterations of Suslin ccc posets keep the ground reals splitting | Yes, second-hand |
| b, cov(M), cov(N) <= r | Blass's Handbook chapter was not reachable | Elementary: a Cohen or random real, or a coarse interval partition, splits a smaller family |
| g in the Laver model | not found | Replaced by 3(a) |

I found no paper stating "s>=b => not Al" or the equivalence 4.7, and no answer to the u<g question. These were a few searches, not a literature survey; the full text of Nyikos 1992 was not reachable.

## 5. Model values and rows

* A script compared the whole table with `tools/universe_properties.py` and closed the rules of section 5 over it. No contradiction, for all 27 models.
* Read in Lean: 6b, 7a, 7b, 9b, 9d, 9e, 11, 11a, 13, 13a. For 10 I used the description in the file and the notes (posets on omega1, length aleph_{omega+1}). The rest are from the notes and the registry.
* All Mp and Al values are right. The only wrong entry in the table is MA* in 6b. The two ? stay open (MA* in 10, MG in 7b).
* Over the 101 rows (c=aleph2 off CH) the rules force Al false except in cells 5, 6, 6B, and Mp false except in cells 4, 9, 10, as section 6 says.
* The rules alone do not force Al in 9d, 9e or 10, or Mp in 9b, 9c, 3, 10. Those use cov(N), unbounded towers and d<=r, which should be added as rules: `d<=r => ~Mp`, `b<d => ~Al`, `t=b => ~Al`, `cov(N)>=b, c=d => ~Al`.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
