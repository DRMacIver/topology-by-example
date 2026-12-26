# Report 27: a hostile reading of `axioms-14.md` (Tr in cell 10, all sections up to 7.10)

Reader: not the author. READ = read here; MEMORY = published, not read here. Material: axioms-14 (version of 05:30), axioms-13, axioms-8 section 2-3, axioms-11 section 2, Reports 12 (3) and 24, headers and definitions of LEAN `RandomGuess`. No Lean built, no data file changed.

**Result.** Section 7 is right: Tr holds in models of the four non-Q rows of cell 10 (CORRECT, with one step supplied), and of the two Q rows (CORRECT AFTER REPAIR: the joint one-step property was only indicated; written out in 2.5). All this is relative to Theorem T' and T'' (Reports 16, 24) and to published preservation theorems (MEMORY). So Tr cannot be refuted in cell 10. 6B Q stays open.

## 1. Errors, most serious first
1. **(N3) is false as stated and contradicts (N2).** "No i.o.e. reals over the stage model in *any* prod h" fails for h = 2: by (N2) the real x itself agrees infinitely often with each partial t : A -> 2, A infinite. (Two late l, l' in A have t(l) = t(l'); a condition forcing x = 1 - t late on A would force x(l) = x(l').) What Lemma P excludes is: *at cofinally many stages W, for every h in W, a later i.o.e. real in prod h.* So the condition is: from some stage on there is an h in W for which no later stage adds one. (Then none is added for any larger h, since a real for a larger h gives one for h: replace values >= h(n) by 0.) Test (i) of 7.4 needs the same correction. It is not used in 7.1-7.5.
2. **Section 5 is wrong**, as 7.0 says. I found the same counterexample before I had read section 7.
3. **7.5, joint one-step property:** the reason given ("finitely many members of F at each step") does not suffice alone. The union of the light sets decided by finitely many members need not be small, since their number depends on the index. Repair in 2.5: use that the tests to be caught are *relations*, with a value at y.
4. **7.2, "the same argument with interpretations":** true, but it needs a remark on the measures, which change with the interpretation. Written in 2.4.
5. **Section 4, "Cohen-type constructions: excluded by c = aleph2 and cov(M) = aleph1":** not a reason. One could add only aleph1 Cohen reals at the end. This is excluded too, by the Lemma in section 3.
6. **(N1)-(N4) are not "necessary for any proof by T''".** (N1) and (N2) are what the proof uses; (N4) follows from (N2). Necessary for the *model*, by any method, is only: from some stage on, some nonmeagre set of aleph1 reals stays nonmeagre.
7. *1.1 (a):* a restricted lag function must be unbounded for the coding windows to fit.

## 2. Verdicts
| Statement | Verdict |
|---|---|
| Lemma P | CORRECT (Bartoszynski's characterisation: MEMORY). Take W containing F and h; f restricted to A_f is a partial function in W |
| axioms-13 5.1, partial version | CORRECT |
| SP excluded from cell 10 | CORRECT |
| (N1) | CORRECT as a sufficient condition; countably many pieces are enough |
| (N2), and the weaker form "tie classes of bounded size" | CORRECT (2.1) |
| (N3) | WRONG as stated; corrected in 1.1 |
| (N4) | CORRECT |
| 2, "Sufficient" | CORRECT |
| 3, MSP: (N2), removal of rare values | CORRECT; the gap is real for that definition; superseded |
| 3, R1 refuted | CORRECT, and more is true (2.2) |
| 4, list of failing criteria | CORRECT except 1.5 above |
| 5 | WRONG (7.0, 7.6) |
| 7.1 Conditioning Lemma, no ties, Fusion Lemma, limits, consequences | CORRECT (2.3) |
| 7.2 MS keeps random reals random | CORRECT; iteration form supplied (2.4) |
| 7.3 | CORRECT, MEMORY for Miller forcing, the Sacks property and limits |
| 7.4 power, plain; T, S | CORRECT |
| 7.5 one-step property | CORRECT AFTER REPAIR (2.5) |
| 7.5 (E) for the coding poset | CORRECT (2.6) |
| 7.6 dominating reals | CORRECT. The positive statement on sequences with \|I_n\| <= h(min I_n) is a sketch: NOT CHECKED, not used |
| 7.7 r = aleph1 < d refutes Tr | CORRECT (r < d implies r = u: MEMORY; the P-point argument was redone; a P-point of character aleph1 has a base decreasing mod finite, so Theorem U applies) |

### 2.1 Bounded ties
If each T ties at most B_T late coordinates, G_{T,i} has at most B_T values l for each n, so the relation g(T,i,T',i') is a bipartite graph of bounded degree, a union of finitely many matchings, all in W. So for each a some infinite b inside a has h_a on b inside one matching. In Lemma D step (1) replace c by b; b is in triv(Phi). Steps (2) and (3) do not use the hypothesis again. Correct.

### 2.2 Why pure decision is hopeless for E2 (sharper than R1)
Let a poset of trees, or of creatures, decide each name with finitely many values by an extension with the same nodes up to n, all nodes of length n deciding the value. Let R be their number. Apply this to x on B 2^R + 1 late coordinates. Each coordinate gets a vector in 2^R; so B + 1 coordinates have the same vector and are tied. Repeating this in a fusion gives unbounded tie classes. So the weaker form of (N2) admits no such poset either. MS escapes, since its fusion changes the decision at most at small sets of nodes and does not bound the number of values by R.

### 2.3 Section 7.1
* *Conditioning.* nu has density 1_C / c. Chain rule: sum D_k <= log(1/c). For g >= 0 depending on x|k, the nu-mean is at most (1/c) times the mu-mean. The conditional probabilities differ by at most (D/2)^(1/2) at each node (Pinsker), then Jensen. Correct.
* *Fusion.* At a level k in [L_(j-1), L_j): parts i < j contribute <= eps/2 (k >= L_i); part j has mass <= eps and so contributes <= eps/2; parts i > j still follow T with mu up to L_(i-1) > k. For k >= L_R all parts are late. Correct. All nodes of length <= N keep their masses, which are positive.
* *Limit.* b_k depends on the masses of nodes of length k + 1, which are frozen from step k + 1 on. The support is the intersection, as mu_lim(s) = mu_n(s) > 0 for n >= |s|. Correct.
* *(Meet).* A step uses D only for finitely many trees T_u in M, so D need not be in M. Each r <= q has a part below a member T'_u. Correct. This is stronger than what random forcing has.
* *T''.* Report 24 used of SP only: fusion for sets outside M, and "for l >= K(T) both values of x(l) are possible above some node of level l". With K(T) = the first level from which on b_k < 1/2 both hold.

### 2.4 Section 7.2
* *Claim.* {(b, z) : z avoids C_m(b) for all m >= m_0} is closed, as C_m(b) is locally constant and clopen. So lambda(A_b cap [s]) is upper semicontinuous in b for each s, and the sets of b used are closed. After passing to C every branch of T' is in C, so Fubini holds for *every* nearly fair measure on T'. D is met after C is fixed. The set of z in A with mu'(av z) >= 1 - eps has at least half the measure of [s] (Markov); none of these z was covered. Correct.
* *Fusion.* D is replaced by its members which read the next name. Nodes with bad probability 1 have total mass <= beta_n; elsewhere the new probability is <= eps. So beta_(n+1) <= beta_n + eps. The bad event of the limit is open, and its approximations have frozen masses, so its probability is < 1; the complement is closed and the Conditioning Lemma applies. Correct. y enters only through the choice among members of M.
* *Interpretations (supplied).* Let p_0 >= p_1 >= ... in M, p_j deciding C_m = C*_m for m < j, and y outside C*_m for m >= n_0. Take p'_j <= p_j reading the names, with measures mu_j, the whole sequence in M. The function phi_j(z) = sum over m >= j of mu_j(z in C_m) has integral <= 2^(1-j). So sum_j phi_j is finite almost everywhere, and phi_j(y) -> 0 as y is random over M. Start the fusion with p'_j for a late j. Then q forces y outside C_m for all m >= n_0. The same for finitely many names with their thresholds. This is the hypothesis of the usual limit theorem.

### 2.5 The one-step property for the systems of `RandomGuess` (repair)
Definition (READ, `Basic.lean`, `Catching.lean`): the names t in M are sequences of relations R_n of V, with weight of the value R_n(c) at most 2^(-n) *for each point c*; "caught" means R_n(y) is inside S for infinitely many n; and this holds for sequences in M.
*MS.* In the fusion of 7.2 let u be a node with av(y) of positive probability, t a name, k a number. For each i apply the Claim in M to the dense set of conditions deciding t(i). Finitely many members T^(i,1), ..., T^(i,r_i) of the family serve all z with av(z) of positive probability, outside a set of measure 2^(-i). Shrink the sets of z served by each member, up to measure 2^(-i), to a partition by *clopen* sets Z_(i,1), ..., Z_(i,r_i). (The part of Z_(i,j) not served has measure at most 2^(1-i).)
Let R*_i be the relation with R*_i(c) = the value at c of the relation which T^(i,j) decides for t(i), for c in Z_(i,j). It is in V, and its value at each c has weight <= 2^(-i), however large r_i is. The sequence is in M. As y is random over M, for all late i the member T^(i,j) with y in Z_(i,j) serves y. As the sequence (R*_i) is caught, for some such i >= k the value R*_i(y) is inside S. Take T'_u = this T^(i,j). It forces t to be caught at i, and gives av(y) probability >= 1 - eps. Different nodes u may use different i. If av(y) has probability 0 at u, only the catching is needed: choose for each i a condition deciding t(i). QED
The trace on X is kept by genericity, as X is in V.
*Silver forcing.* At a step with 2^i stems let the i' -th candidate in M decide t(i') above each stem, and the next segments of the names. The union over the stems has weight <= 2^(i - i'), and so have the unions of the segments; so `Good.select` gives one candidate which serves both. Correct.
Hence `IsCompanion` (READ) can be satisfied by Silver, MS and Miller forcing together: isomorphism condition, one step, small names.

### 2.6 (E) for the coding poset
* F^y is a condition: only strings of finitely many ground points are removed at big nodes; these form a light set in V. Labels of l in Y stay from some level on, as different points have different initial segments there. At nodes that are not big no successor is removed, because y does not meet the light set of F beyond |u|. So no contradiction between two tuples can occur: the demand is always "omitted".
* e_u is in N: the tuples range over all l outside Y. x_a is one of them, but need not be in N. "Undefined" is treated as a third value of the name.
* The walk from u to t may use arbitrary strings of F at big nodes. This is allowed, since one string at each level beyond |u| above each of the 2^len(|u|) successors has small total weight (quadratic growth of len).
* The walks depend on (A, z), so their sequence is in N', and S must catch N'. Points outside N' are avoided by `Catches`; points in N' outside N by the choice of a (l not in Y), and because the missing successors come from sets chosen in N (l in Y): a point outside N meets the union of a sequence of light sets of N with summable weights only finitely often.
* The indices l in N, not in Y, which have entered the list must be avoided by F from the start (step 2 of Report 12, 3.3). The text does not say so.
* No joint condition for (E) and "good" is needed: catching holds at each stage, and it gives generic conditions for all N.

### 2.7 Attacks which failed
* *Too much?* Localisation refutes Tr, so cof(N) > aleph1 must hold. It does: a slalom of width w on blocks of more than 2^w coordinates would tie two of them. No conflict with non(N) = non(M) = aleph1.
* *A Laver-type rule.* MS has no pure decision, by 2.2.
* *P-points.* x splits each old infinite set, so r = c, as 7.7 requires.
* *The older entries ~Tr* in the same rows are models without Silver and MS stages.

## 3. My own work on cell 10, by routes not in the file
**Start 05:31:29, end 05:33:58 (`date`): about two and a half minutes of clock time, not 15.** I stopped when section 7 appeared and proved to be right, as it settles the question; the rest of the time went into checking it.
*Route tried:* take the model of cell 9 with Tr (Silver, random, Miller; cov(M) = aleph1 < d) and add aleph1 Cohen reals at the end. This gives non(M) = aleph1 at once. It fails, for a reason which excludes all such routes:
**Lemma (PROVED HERE; possibly in Cichon-Pawlikowski 1986, not read).** *Let c in omega^omega be Cohen over V. In V[c]: non(M) <= b(V) and cov(M) >= d(V).*
*Proof.* Let x be a name for a member of omega^omega. For a string s and n let sigma(s,n) be an extension of s deciding x(n), rho_s(n) its length. Let m in V be such that m(n) > rho_s(n) for infinitely many n, for each s. Then c(m(n)) = x(n) for infinitely many n: given s and k take n >= k with m(n) > rho_s(n), and extend sigma(s,n) by the decided value at the place m(n). For non(M): let rho dominate all rho_s; some member m of an unbounded family of size b is not dominated by rho; so the reals c o m, m in this family, form a set as in Bartoszynski's characterisation of non(M). For cov(M): fewer than d names give fewer than d functions rho_s; one m is dominated by none of them; so one real c o m is infinitely often equal to all the named ones. QED
So a Cohen real over a model with d > aleph1 gives cov(M) > aleph1: no model of cell 10 is such an extension. Neither a realisation by another route nor a refutation was found; a refutation is excluded by 7.4.

## 4. Values
The six lists of 7.9 agree with the arguments. I did not run the tool and wrote no entry. After 2.5 I would accept `checked: true` for all six. Weakest points for a further reader: 7.5, and the published preservation theorems for "y stays random" in countable-support limits and for Miller forcing.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
