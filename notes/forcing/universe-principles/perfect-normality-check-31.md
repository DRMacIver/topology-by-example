# Check 31: `perfect-normality-15.md`, section 2 (N with a Q-set and a Souslin tree, cells 9 and 4)

Second sceptical reading for the Lean plan, 23 December 2026. *Not fully independent:* `perfect-normality-check-18.md`
had already read these sections, and I read it before finishing; each argument below I went through myself.
Labels: PROVED HERE = written out below; read = I read the source named; from memory = not looked up.

## 1. Verdict
* **Errors: none that touches Theorem 2.7.** N holds in 9 Q T and 4 Q T.
* 2.6 cannot be used as printed: "if the guess satisfies the above" has to be replaced by the conditions 1 and 2 of
  check 18, R1; the bookkeeping needs R2 and the isomorphism condition R3. I went through the three repairs and agree.
* The remark "no second reader" in the text is out of date (check 18, and now this file).
* 2.3 has a shorter proof, without ranks (section 3), and the poset needs no points of X at all (section 4).

## 2. The arguments
* **2.2.** If E(p)\U_a were not in 𝓖, a member of 𝓖 inside E(p) would miss it, so lie in U_a, and be small. Correct.
* **2.3.** p is countable, so a node with Y(s)∈𝓖 gets a rank. A node s∈p' has infinitely many u near each z_j with s∪u∈p,
  almost none of them ranked; so q stays in p'. The stem of r<=q, r∈Δ, is settled. Correct. The step from t to
  t∪u_1∪...∪u_k as *one* step is where it matters that a condition need not contain the nodes in between.
* **2.4.** The blocks used are pairwise disjoint intervals of choices, so a node of q has one history. Correct.
* **2.5(b).** The values v with acc(C^v)∈𝓖 form a finitely branching tree of infinite height, so f_t exists, and in N since
  𝓖∈N. The number of candidates for f(n) is the number of states with m(t)<=n. Correct.
* **2.5(c).** g depends on p and f only; a quintuple of number e uses k∈A, k>=e, so its value is at most g(k). Correct.
* **2.5(d).** For fixed (e,i) the sequence (u_m) is in N, so {k(u_m,m)} is a set of N which meets all rows. Correct.
* **2.5(e).** On a branch of T the C_v increase and are subsets of one countable set, so they are eventually constant (T keeps ω₁);
  v_1 decides the value and the place. The conditions that put some v>=v_1 into O are open and dense, and a node settled for them lies
  in some C_v=C_{v_1}. Hence acc(C_{v_1})∈𝓖 by 2.3, against v_1∈T'. Correct.
* **2.6.** With M of size ℵ₁, containing ω₁ and the countable subsets of λ of W_λ, a closed set coded there satisfies
  F∩M⊆U_a iff F⊆U_a; so (F1), (F2) pass to the guess for the class 𝒞 of R1, and only sets of 𝒞 are used. B is almost contained in
  each V_{a,n}, so it has no accumulation point in X. Correct with R1.
* **2.7.** The lists of what the partners need agree with `IsPartner` (cell 9) and `IsCompanion` (cell 4) (read). Correct with R2, R3.

## 3. 2.3 without ranks (PROVED HERE)
Let C(s) be the set of u with s∪u∈p settled, and S the set of s∈p with acc(C(s))∈𝓖.
(i) If s∈p and acc{u : s∪u∈S}∈𝓖, then s∈S. For take y in this set and in all acc(C(s∪u)), s∪u∈S; near y there is u with s∪u∈S, and then
u'∈C(s∪u); so u∪u'∈C(s) is near y. The set of these y is in 𝓖 by (G1).
(ii) Suppose s_0∈p\S. Let q be the set of the nodes of p\S which are s_0 or extend it. For s∈q the u with s∪u∈p are those with s∪u∈S and
those with s∪u∈q. The first set has acc not in 𝓖 by (i), so the second has it in 𝓖 by (G2). So q is a condition.
Take r<=q in Δ and s=st(r). Then s is settled, and so is s∪u for each s∪u∈r, as Δ is open; so C(s) contains the steps of r at s, and s∈S. Contradiction. QED

## 4. What the poset uses
Let 𝓗 be the family of the sets C of finite nonempty sets with acc(C)∈𝓖. A condition is a tree p all of whose sets of steps are in 𝓗
(by (G1) this says E(p)∈𝓖). All of 2.3-2.5 follows from five properties of 𝓗, besides ∅∉𝓗 and
that the set of all nonempty finite sets is in 𝓗 (PROVED HERE):
1. supersets of members are members; 2. C∪C'∈𝓗 gives C∈𝓗 or C'∈𝓗; 3. {u∈C : min u>=m}∈𝓗 for C∈𝓗;
4. *merging:* if B∈𝓗 and C_u∈𝓗 for u∈B, then {u∪u' : u∈B, u'∈C_u}∈𝓗;
5. *choice:* if C_k∈𝓗 for k<ω, there are v(k,l)∈C_k such that {v(G(l),l) : l<ω}∈𝓗 for **every** G:ω→ω.
Proof of 4 and 5: take {y_j} in 𝓖 inside all the sets acc(C_k) (and acc(B)); for l=(j,i) let v(k,l)∈C_k lie in W^{y_j}_i. All y_j are in the acc of
{v(G(l),l)}, whatever G is.
Use: 2.3 needs 1, 2, 4. Fusion: apply 5 at each state and let G push the blocks beyond those used. (b): G(l) is the length decided.
(c): G(l)∈A, not below the number of (state,l). (d): for fixed l the set {k(v(m,l),m) : m<ω} is in N, so it meets H; let G(l) be such an m.
(e): 2.3 and fusion. The transfer of 2.4 is not needed: 5 may be applied to sets C outside N.

## 5. Times
Reading began 05:36:04, this file was written after 05:40:29 (`date`, UTC). Afterwards 2.3 (as in section 3), 2.4, properness and 2.5(e) were proved in Lean
for families with the five properties of section 4, and such families were obtained from points
(`lean/TopologyByExample/Wip/PointFamilies3/`, built with `--wfail`). 2.2, 2.5(b)-(d), 2.6 and 2.7 are checked on paper only.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
