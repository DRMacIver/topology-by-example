# Check 19: `perfect-normality-13.md`, part (a), theorem A (N in the row 3 Q T)
Read as a hostile second reader. Notation of part 13. "10, 4.x" is `perfect-normality-10.md` with the repairs of `perfect-normality-check-11.md`, "15" is `perfect-normality-15.md`.

## 1. Verdict
**Theorem A stands.** The gap named by the author (limits) is closed in section 3; Miyamoto's theorem is not needed. Small repairs in section 2. All 13 values are right. Remark 1 gives more than it says for cells 7 and 8, and fails for 4, 9, 10 (sections 4, 5).

## 2. A.1-A.3, line by line
* **A.1 correct.** On the piece [δ_{r-1},δ_r) only finitely many values of e_{δ_r} are <=z_{r-1}, so e_δ=*e_{δ_r}↾piece, and on finitely many earlier pieces the functions e_{δ_s} agree mod finite. The definition is not circular: e_δ↾δ_r uses z_0,...,z_{r-1} only. (*) at successors: e_{i+1}(i)=0 and B_{i+1}⊆B_i. (*) at limits is right in both cases (e_δ(i)<e_{δ_r}(i) or not).
* *Repair 1.* 10, section 4 asks for a <*-increasing family of increasing functions; (n_i) is only <=*-increasing and nondecreasing. Two uses. (α) "For infinite K and g some n_ξ is larger than g at infinitely many points of K": let k(m) be the least element of K that is >=m and G(m)=max{g(k):k<=k(m)}. If n_ξ(m)>G(m), then n_ξ(k(m))>=n_ξ(m)>g(k(m)).
  (β) "One ξ serves all stems": if n_ξ<=*ġ is forced and ξ(s)<=ξ, then n_{ξ(s)}<=*ġ. So <=* is enough.
* **A.2 correct.** The first coordinates are bounded as w1 is regular in V'; if z_n<=k<z_{n+1} then n_δ(k)=z_{n+1}. For T: b_x is N-generic since T is Souslin in V', and a function on a countable set in N[b_x] is in N since T is distributive (this also puts the choice s↦p'(s) of A.3 in N).
* **A.3 correct.** p_{k+1} is undefined at z_l, l>n: by e_δ(i')<=z_{n+1}<=z_l, m'<z_{n+1} and (*). The sets A_j, j<δ, get all but finitely many values in one step (i), so later steps change finitely many; for j>=δ use A_j⊆*B_δ. A condition below q can be defined on w(s_n) and then is below some p_{k+1}∪t. Finite changes keep conditions, so the generic f is total. The sets {A : A\k⊆f^{-1}(1)} are closed.
* Cohen forcing and M(G) keep (n_i) unbounded (countable poset; 10, 4.5) and are ccc, sigma-centred, so they keep T. Nothing in this excludes cov(M)>aleph1: b=aleph1<cov(M) already holds after aleph2 Cohen reals.

## 3. Limits, in full
**Lemma.** *Let P_α be a countable support iteration of proper posets, α a limit, such that for all β<α, V[G_β] satisfies "(n_i) is unbounded" and "T is Souslin". Then so does V[G_α].*
Proof. Let p⊩"ġ bounds all n_i", or p⊩"Ḋ⊆T is dense and open". Take a countable elementary N with all this in it, δ=N∩w1, γ_k∈N increasing and cofinal in sup(N∩α) (any cofinality of α), a list (E_k) of the dense sets of P_α in N, and a list (x_k) of T_δ in which each node occurs. Build q_k∈P_{γ_k}, N-generic, q_{k+1}↾γ_k=q_k, and P_{γ_k}-names p_k, forced by q_k to be in N∩P_α with p_k↾γ_k∈G_{γ_k}; p_0=p, p_{k+1}<=p_k.
Work in V[G_{γ_k}], q_k∈G_{γ_k}. N[G_{γ_k}] is an elementary submodel with N[G_{γ_k}]∩w1=δ. First extend p_k into E_k. *Then the task.* (1) For j<w let r_j<=p_k in N, r_j↾γ_k∈G_{γ_k}, decide ġ(j)=g(j), the sequence being in N[G_{γ_k}]. (n_i) is unbounded here, so some ξ∈N has n_ξ≰*g, and n_ξ<=*n_δ. So there is j>k with g(j)<n_δ(j). Let p_{k+1}=r_j.
(2) The set of y∈T such that some r<=p_k with r↾γ_k∈G_{γ_k} forces y∈Ḋ is dense and is in N[G_{γ_k}]. T is Souslin here, so this set has a member y below x_k; it is in N. Let p_{k+1} be such an r∈N.
By the extension lemma for proper iterations there is an N-generic q_{k+1}∈P_{γ_{k+1}} with restriction q_k that forces p_{k+1}↾γ_{k+1}∈G_{γ_{k+1}}. Let q=∪q_k. As the support of a condition in N is contained in N, q<=p_k for all k in the usual sense (q forces p_k∈G). So q is N-generic and forces ġ(j)<n_δ(j) for infinitely many j, a contradiction; or it forces that each x∈T_δ has a predecessor in Ḋ, so that maximal antichains are countable. QED
*Repair 2.* So the sentence "at cofinality >w new reals do not appear" is not needed for B and T. It is needed, and true for proper countable support iterations, in the reflection at cofinality w1.
*Rest of A.4.* Iterands have size aleph1 under CH, so CH holds before w2 and the aleph2-chain condition holds. For λ of cofinality w1 a countable sequence of reals of V_λ is in an earlier model, and the solutions for objects of V_λ are in V_λ for almost all such λ; 10, 4.6 uses no more. At the wrong guesses an ultrafilter G keeping B exists by 4.5 with the promises only. Unsplit reals are added at aleph2 stages.
*Values:* ~BN, ~X, ~D, ~C (t<=b), ~Hu, Me (d>=cov(M)), R, M (non(M)>=s), ~E, ~Z and ~Co (b=aleph1), ~O, ~Pa (d>aleph1). With T also ~L, ~K. No conflict with "WB, T => ~N": the Q-set refutes WB.

## 4. Remark 1: cells 7 and 8   (PROVED HERE, no second reader; the T rows use 15, section 2, also unread)
*A stronger tower.* Let (f_η) enumerate w^w. In A.1 at a limit δ first choose c_δ∈2^w in all dense open sets coded by f_η, η<δ; let (g_i) list the functions g∈w^w computed from c_δ and the names coded by f_η, η<δ; and choose also z_r>g_i(z_{r-1}) for i<=r. All of A.1 stays true. For N∋(f_η) in V, δ=N∩w1, the reals of N are the f_η, η<δ. So in V:
(J_N) c_δ is Cohen over N, and each g∈N[c_δ] has g(z_n)<z_{n+1} for infinitely many even n and infinitely many odd n.
**4.1 Lemma.** *If (J_N) holds in V', N as in A.2, Q∈N, p∈Q∩N, then some N-generic q<=p forces (J_{N[G]}), for Q=Q_Y, Cohen forcing, 𝒵*P of part 15, and proper posets adding no reals. Without c_δ (only g∈N) also for wide trees. Countable support limits keep it.*
Proof. A name for a function of N[G][c_δ] is a name ġ for Q×Cohen. *Q_Y.* In A.3 let w(s) be given. The set of σ∈2^{<w} for which there is p' extending p_k, undefined on w(s), such that (p'∪t,σ) decides ġ(max s) for all t:w(s)→2 is dense (treat the t one after the other, extending σ), so some σ⊂c_δ is in it. This gives Φ∈N[c_δ], and g for it as in A.2, now g∈N[c_δ]. By (J_N) there is n of the wanted parity with g(z_n)<z_{n+1}.
For a name of a dense open set O the same argument gives p'(s) and σ⊂c_δ with p'(s)∪t⊩[σ]⊆O for all t.
*Cohen:* possible values of ġ below a condition are given by a function in N[c_δ]; the two reals are mutually generic. *No new reals:* N[G] has the reals of N for suitable q. *𝒵*P:* let (t,r) be a state, C_{k,τ} the set of u for which some pure r_u and σ⊇τ decide ġ(k). By 15, 2.3 there is E∈𝓖∩N contained in acc(C_{k,τ}) for all k,τ. For e∈E and i the set of σ which decide ġ(k) with some r_u, u⊆W^e_i, is dense and in N.
So there is a function in N[c_δ] giving values at k by u⊆W^e_i and σ⊂c_δ, and some n of the wanted parity has value <z_{n+1} at k=z_n. So e, hence cl(E), is in acc of the set of good u, and the transfer of 15, 2.4 applies. Dense open sets in the same way. *Wide trees:* finite bounds as in part 2, 1.3. *Limits:* section 3, with "possible value given by some r<=p_k and σ⊂c_δ". QED
(J_N) for all such N gives that (n_i) is unbounded in V[G_β], so Q_Y is proper there by A.3; no relative iteration theorem is needed. It gives b=aleph1. By parity the sets ∪{[z_n,z_{n+1}) : n even} (δ<w1) are a splitting family: apply it to g(k)=the least element >=k of x. So s=aleph1. With c_δ: {c_δ : δ<w1} is not meagre.
**4.2 Theorem.** *N holds in universes of the rows 7 Q T, 8 Q T and 8 Q S.* Proof. Countable supports, length w2, Q_Y for all Y⊆w1 and Cohen forcing cofinally.
*8 Q S:* over GCH, with P(𝒳) at the stages of cofinality w1. It is totally proper with the aleph2-p.i.c., so N and SH hold by part 3, theorem 4.1. non(M)=aleph1 by (c_δ), cov(M)>aleph1 by Cohen reals. **Part 15 is not used.** This is the case (d) which I had left: the labels z⊆X' are gone, because conditions of Q_Y mention no points of the Q-set.
*8 Q T:* over V=L, with 𝒵*P at the stages guessed by diamond (15, 2.6) in place of P(𝒳). *7 Q T:* the same with wide trees, which make the old reals meagre, and (J_N) without c_δ: non(M),cov(M)>aleph1, s=b=aleph1. T survives by A.3, 15, 2.5(e) and section 3. QED

## 5. Remark 1: cells 4, 9, 10 are impossible with this tower   (PROVED HERE)
**Proposition.** *Let V⊆V_λ⊆V', the tower in V, and let some function in V' not be dominated by V_λ. Then Q_Y adds over V' a real that is Cohen over V_λ.* So with d>aleph1 and Q_Y used cofinally cov(M)>aleph1.
Proof. There are h_0<h_1<... in V' such that for each φ∈V_λ, h_{n+1}>=φ(h_n) for infinitely many n. (Let h∈V' be increasing and not dominated by V_λ. If the iterates of h, starting at 0, do not work for some φ∈V_λ, φ increasing, φ(k)>k, then h_{n+1}<φ(h_n) for almost all n, and for m∈[h_n,h_{n+1}) we get h(m)<=h_{n+2}<φ(φ(m)) for almost all m, a contradiction.)
Let (σ_v) list 2^{<w}, θ(x)=σ_v if 2^v is the largest power of 2 dividing x, θ(0)=∅. Each interval of 2^{v+1} positive integers has an x with θ(x)=σ_v. For the generic f let x_n be the number of k∈[h_n,h_{n+1}) with f(k)=1, and c=θ(x_0)⌢θ(x_1)⌢.... Let D∈V_λ be dense open and p a condition, undefined on B_i\m.
The length of θ(x_0)⌢...⌢θ(x_{n-1}) is at most β(h_n), β∈V_λ. For k<w let v(k) be so large that each string ρ of length <=β(k) has some σ_v, v<=v(k), with ρ⌢σ_v∈D, and let φ(k) be such that B_i∩[k,φ(k)) has at least 2^{v(k)+2} elements. φ∈V_λ. Take n with h_n>=m, h_{n+1}>=φ(h_n). Define p at the missing points below h_n and at the missing points of [h_n,h_{n+1})\B_i.
The free points of B_i allow x_n to be any number of an interval of length >2^{v+1}, so θ(x_n)=σ_v is possible, and c is forced into D. QED
So for 4 and 9 the library's coding has to be used, as in 15, 2.7. **10 Q T stays a LEAD**, with the failure point of 15, section 3.

## 6. Values, times
Entered: `tower-chunk-canjar-qset-tree` (3 Q T, N), `checked: true`. Entered with `checked: false`: `tower-cohen-qset-notree` (8 Q S), `tower-cohen-qset-tree` (8 Q T), `tower-wide-cohen-qset-tree` (7 Q T).
Script (`date` 04:05:39): N forced 20, both 52, one value 22, unknown 7. The main file `notes/forcing/universe-principles.yaml` now has the code PF twice; I dropped the second copy for the count only.
Reading, sections 3-5 and writing: from 04:02:07; this file was saved just after 04:05:16. No separate times were taken for the sections. No web search. Nothing was compiled.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
