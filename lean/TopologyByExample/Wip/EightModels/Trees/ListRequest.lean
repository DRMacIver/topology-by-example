/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Trees.Choices
import Mathlib.Tactic.Ring

/-!
# One list for all parameters

Let countably many families of subsets of `ω` with parameters from `X` be given by tests such that
any finitely many members have a common element. Let `g l j` be functions on `ω`, bounded by `b j`,
and suppose that the families contain the sets on which `g l j` has a fixed value `v l j`. If the
localization property holds, then there is one sequence of narrow sets `L j` such that all sets
`{k : ∀ j, g l j k = v l j ∨ g l j k ∈ L j}` can be added.

For finitely many members of the families and finitely many tuples `l`, and for each number `q`, we
choose a common element `k` at which `g l j k = v l j` for the first places `j`. The number of
places depends on `q`. Then we apply localization to the vector of the values at the elements chosen
for the first numbers `q`.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.EightModels.Trees

open Encodable

/-- The digit with number `i` of the number `c` in base `B`. -/
@[expose] def digit (B c i : ℕ) : ℕ := c / B ^ i % B

/-- Numbers are determined by their digits. -/
private theorem existsUnique_digits {B : ℕ} (n : ℕ) (f : ℕ → ℕ) (hf : ∀ i < n, f i < B) :
    ∃ c < B ^ n, (∀ i < n, digit B c i = f i) ∧
      ∀ c' < B ^ n, (∀ i < n, digit B c' i = f i) → c' = c := by
  induction n generalizing f with
  | zero =>
    exact ⟨0, by simp, fun _ h ↦ (Nat.not_lt_zero _ h).elim, fun c h _ ↦ by simpa using h⟩
  | succ n ih =>
    obtain ⟨c, hc, h, hu⟩ := ih (fun i ↦ f (i + 1)) fun i hi ↦ hf _ (Nat.succ_lt_succ hi)
    have h0 := hf 0 n.succ_pos
    have hB : 0 < B := (Nat.zero_le _).trans_lt h0
    have hs (c i : ℕ) : digit B c (i + 1) = digit B (c / B) i := by
      unfold digit
      rw [Nat.pow_succ', Nat.div_div_eq_div_mul]
    refine ⟨f 0 + B * c, ?_, fun i hi ↦ ?_, fun c' hc' h' ↦ ?_⟩
    · calc f 0 + B * c < B + B * c := Nat.add_lt_add_right h0 _
        _ = B * (c + 1) := by ring
        _ ≤ B * B ^ n := Nat.mul_le_mul_left _ hc
        _ = B ^ (n + 1) := (Nat.pow_succ').symm
    · rcases i with _ | i
      · simp [digit, Nat.mod_eq_of_lt h0]
      · rw [hs, Nat.add_mul_div_left _ _ hB, Nat.div_eq_of_lt h0, Nat.zero_add]
        exact h i (Nat.lt_of_succ_lt_succ hi)
    · have h1 : c' / B = c := hu _ (by
        rw [Nat.div_lt_iff_lt_mul hB, ← Nat.pow_succ]
        exact hc') fun i hi ↦ (hs c' i).symm.trans (h' _ (Nat.succ_lt_succ hi))
      have h2 : c' % B = f 0 := by simpa [digit] using h' 0 n.succ_pos
      rw [← h1, ← h2, Nat.mod_add_div]

variable {X : Type*} [LinearOrder X] {𝓑 : Set (List X → ℕ → Prop)} {𝓓 : Set (ℕ → X)} {d : ℕ → X}
  {β : Type} [Primcodable β] {R : List X → β × ℕ → Prop} {g : List X → ℕ → ℕ → ℕ}
  {v : List X → ℕ → ℕ} {b Q : ℕ → ℕ}

/-- The common elements for finitely many requests at which the first values are the limits. -/
private def Req (d : ℕ → X) (R : List X → β × ℕ → Prop) (g : List X → ℕ → ℕ → ℕ)
    (v : List X → ℕ → ℕ) (Q : ℕ → ℕ) (w : List X)
    (π : List (List (ℕ ⊕ ℕ) × β) × List (List (ℕ ⊕ ℕ))) (q k : ℕ) : Prop :=
  (∀ p ∈ π.1, R (p.1.map (look d w)) (p.2, k)) ∧
    ∀ u ∈ π.2, ∀ j, Q j ≤ q → ∀ e, g (u.map (look d w)) j k = e →
      v (u.map (look d w)) j = e

private theorem bor_req (h𝓑 : TestClass 𝓑 𝓓) (hd : d ∈ 𝓓) (hR : Bor 𝓑 R)
    (hg : Bor 𝓑 fun l (p : (ℕ × ℕ) × ℕ) ↦ g l p.1.1 p.1.2 = p.2)
    (hv : Bor 𝓑 fun l (p : ℕ × ℕ) ↦ v l p.1 = p.2) (hQ : Primrec Q) :
    Bor 𝓑 fun w (p : ((List (List (ℕ ⊕ ℕ) × β) × List (List (ℕ ⊕ ℕ))) × ℕ) × ℕ) ↦
      Req d R g v Q w p.1.1 p.1.2 p.2 := by
  obtain ⟨G, hG, hGb⟩ : ∃ G : List X → (ℕ × ℕ) × ℕ → Prop, (∀ l j k e, g l j k = e ↔
    G l ((j, k), e)) ∧ Bor 𝓑 G := ⟨_, fun _ _ _ _ ↦ Iff.rfl, hg⟩
  obtain ⟨V, hV, hVb⟩ : ∃ V : List X → ℕ × ℕ → Prop, (∀ l j e, v l j = e ↔ V l (j, e)) ∧
    Bor 𝓑 V := ⟨_, fun _ _ _ ↦ Iff.rfl, hv⟩
  unfold Req
  simp only [hG, hV]
  tests h𝓑 hd [hR, hGb, hVb, hQ]

open scoped Classical in
/-- The least common element. -/
private noncomputable def sel (d : ℕ → X) (R : List X → β × ℕ → Prop) (g : List X → ℕ → ℕ → ℕ)
    (v : List X → ℕ → ℕ) (Q : ℕ → ℕ) (w : List X)
    (π : List (List (ℕ ⊕ ℕ) × β) × List (List (ℕ ⊕ ℕ))) (q : ℕ) : ℕ :=
  if h : ∃ k, Req d R g v Q w π q k then Nat.find h else 0

omit [LinearOrder X] [Primcodable β] in
private theorem sel_eq_iff {w : List X}
    {π : List (List (ℕ ⊕ ℕ) × β) × List (List (ℕ ⊕ ℕ))} {q k : ℕ} : sel d R g v Q w π q = k ↔
      (Req d R g v Q w π q k ∧ ∀ k', k' < k → ¬ Req d R g v Q w π q k') ∨
        ((∀ k', ¬ Req d R g v Q w π q k') ∧ k = 0) := by
  classical
  unfold sel
  split_ifs with h
  · rw [Nat.find_eq_iff]
    exact ⟨.inl, fun h' ↦ h'.resolve_right fun h' ↦ h.elim h'.1⟩
  · simp only [not_exists] at h
    exact ⟨fun h' ↦ .inr ⟨h, h'.symm⟩, fun h' ↦ h'.elim (fun h' ↦ (h _ h'.1).elim) (·.2.symm)⟩

/-- The finitely many requests coded by a number. -/
private def reqs (β : Type) [Primcodable β] (N : ℕ) :
    List (List (ℕ ⊕ ℕ) × β) × List (List (ℕ ⊕ ℕ)) := (decode N.unpair.2).getD ([], [])

private theorem primrec_reqs : Primrec (reqs β) :=
  Primrec.option_getD.comp (Primrec.decode.comp (Primrec.snd.comp .unpair)) (.const _)

/-- The entries of the vector: the values for the tuple with number `i / Q j` at the element chosen
for the number `i % Q j`. The length of the tuple `l` codes the requests. -/
private noncomputable def entry (d : ℕ → X) (R : List X → β × ℕ → Prop) (g : List X → ℕ → ℕ → ℕ)
    (v : List X → ℕ → ℕ) (Q : ℕ → ℕ) (l : List X) (j i : ℕ) : ℕ :=
  ((reqs β l.length).2[i / Q j]?).elim 0 fun c ↦
    g (c.map (look d (l.take l.length.unpair.1))) j
      (sel d R g v Q (l.take l.length.unpair.1) (reqs β l.length) (i % Q j))

private theorem bor_entry (h𝓑 : TestClass 𝓑 𝓓) (hd : d ∈ 𝓓) (hR : Bor 𝓑 R)
    (hg : Bor 𝓑 fun l (p : (ℕ × ℕ) × ℕ) ↦ g l p.1.1 p.1.2 = p.2)
    (hv : Bor 𝓑 fun l (p : ℕ × ℕ) ↦ v l p.1 = p.2) (hQ : Primrec Q) :
    Bor 𝓑 fun l (p : (ℕ × ℕ) × ℕ) ↦ entry d R g v Q l p.1.1 p.1.2 = p.2 := by
  obtain ⟨S, hS, hSb⟩ : ∃ S : List X →
      ((List (List (ℕ ⊕ ℕ) × β) × List (List (ℕ ⊕ ℕ))) × ℕ) × ℕ → Prop,
      (∀ w π q k, Req d R g v Q w π q k ↔ S w ((π, q), k)) ∧ Bor 𝓑 S :=
    ⟨_, fun _ _ _ _ ↦ Iff.rfl, bor_req h𝓑 hd hR hg hv hQ⟩
  obtain ⟨G, hG, hGb⟩ : ∃ G : List X → (ℕ × ℕ) × ℕ → Prop, (∀ l j k e, g l j k = e ↔
    G l ((j, k), e)) ∧ Bor 𝓑 G := ⟨_, fun _ _ _ _ ↦ Iff.rfl, hg⟩
  have h1 : Bor 𝓑 fun w (p : ((List (List (ℕ ⊕ ℕ) × β) × List (List (ℕ ⊕ ℕ))) × ℕ) × ℕ) ↦
      sel d R g v Q w p.1.1 p.1.2 = p.2 := by
    simp only [sel_eq_iff, hS]
    tests h𝓑 hd [hSb]
  obtain ⟨S', hS', hSb'⟩ : ∃ S : List X →
      ((List (List (ℕ ⊕ ℕ) × β) × List (List (ℕ ⊕ ℕ))) × ℕ) × ℕ → Prop,
      (∀ w π q k, sel d R g v Q w π q = k ↔ S w ((π, q), k)) ∧ Bor 𝓑 S :=
    ⟨_, fun _ _ _ _ ↦ Iff.rfl, h1⟩
  have hu : Primrec fun n : ℕ ↦ n.unpair.1 := Primrec.fst.comp .unpair
  refine Bor.of_iff (R := fun l (p : (ℕ × ℕ) × ℕ) ↦
    (∃ c, (reqs β l.length).2[p.1.2 / Q p.1.1]? = some c ∧
      ∃ k, S' (l.take l.length.unpair.1) ((reqs β l.length, p.1.2 % Q p.1.1), k) ∧
        G (c.map (look d (l.take l.length.unpair.1))) ((p.1.1, k), p.2)) ∨
      ((reqs β l.length).2[p.1.2 / Q p.1.1]? = none ∧ p.2 = 0)) ?_ fun l p ↦ ?_
  · tests h𝓑 hd [hSb', hGb, hQ, hu, primrec_reqs (β := β), Primrec.nat_div, Primrec.nat_mod,
      Primrec.list_getElem?, Primrec.option_some]
  · simp only [← hS', ← hG, entry]
    cases (reqs β l.length).2[p.1.2 / Q p.1.1]? <;> simp [eq_comm]

omit [LinearOrder X] [Primcodable β] in
private theorem entry_lt [Primcodable β] {B : ℕ → ℕ} (hb : ∀ l j k, g l j k < B j) (l : List X)
    (j i : ℕ) : entry d R g v Q l j i < B j := by
  have h0 : 0 < B j := (Nat.zero_le _).trans_lt (hb [] j 0)
  unfold entry
  cases (reqs β l.length).2[i / Q j]? with
  | none => exact h0
  | some c => exact hb _ _ _

/-- **One list for all parameters.** The localization property is used for the functions with values
below `B j ^ (Q j * Q j)`, and `Λ S` is any property of the sets `S` which it gives. The list
consists of the digits of the members of `S`. -/
theorem exists_list (h𝓑 : TestClass 𝓑 𝓓) (hR : Bor 𝓑 R) (hc : Cons R)
    (hg : Bor 𝓑 fun l (p : (ℕ × ℕ) × ℕ) ↦ g l p.1.1 p.1.2 = p.2)
    (hv : Bor 𝓑 fun l (p : ℕ × ℕ) ↦ v l p.1 = p.2)
    (hlim : ∀ l j, ∃ z n, ∀ k, R z (n, k) → g l j k = v l j)
    {B : ℕ → ℕ} (hB : Primrec B) (hb : ∀ l j k, g l j k < B j) (hQ : Primrec Q) (hQm : Monotone Q)
    (hQu : ∀ n, ∃ j, n < Q j) {Λ : (ℕ → ℕ → Prop) → Prop}
    (hloc : ∀ G : List X → ℕ → ℕ, (Bor 𝓑 fun l (p : ℕ × ℕ) ↦ G l p.1 = p.2) →
      (∀ l j, G l j < B j ^ (Q j * Q j)) → ∃ S, Λ S ∧ ∀ l, ∃ k, ∀ j ≥ k, S j (G l j)) :
    ∃ S, Λ S ∧ ∀ (s : List (List X × β)) (t : List (List X)), ∃ k,
      (∀ p ∈ s, R p.1 (p.2, k)) ∧ ∀ l ∈ t, ∀ j,
        g l j k = v l j ∨ ∃ c, S j c ∧ ∃ i < Q j * Q j, digit (B j) c i = g l j k := by
  classical
  obtain ⟨d, hd, -⟩ := h𝓑.sect h𝓑.zero
  have hE := bor_entry h𝓑 hd hR hg hv hQ
  have hex (l : List X) (j : ℕ) := existsUnique_digits (Q j * Q j) (entry d R g v Q l j)
    fun i _ ↦ entry_lt hb l j i
  choose G hG hGe hGu using hex
  obtain ⟨S, hS, hSG⟩ := hloc G (by
    obtain ⟨E, hE', hEb⟩ : ∃ E : List X → (ℕ × ℕ) × ℕ → Prop, (∀ l j i e,
      entry d R g v Q l j i = e ↔ E l ((j, i), e)) ∧ Bor 𝓑 E := ⟨_, fun _ _ _ _ ↦ Iff.rfl, hE⟩
    have hpow : Primrec₂ fun a b : ℕ ↦ a ^ b := Primrec₂.unpaired'.mp Nat.Primrec.pow
    refine Bor.of_iff (R := fun l (p : ℕ × ℕ) ↦ p.2 < B p.1 ^ (Q p.1 * Q p.1) ∧
      ∀ i, i < Q p.1 * Q p.1 → E l ((p.1, i), p.2 / B p.1 ^ i % B p.1)) ?_ fun l p ↦ ?_
    · tests h𝓑 hd [hEb, hB, hQ, hpow, Primrec.nat_mul, Primrec.nat_div, Primrec.nat_mod]
    · simp only [← hE']
      constructor
      · rintro ⟨h, h'⟩
        exact (hGu l p.1 p.2 h fun i hi ↦ (h' i hi).symm).symm
      · intro h
        rw [← h]
        exact ⟨hG l p.1, fun i hi ↦ (hGe l p.1 i hi).symm⟩) hG
  refine ⟨S, hS, fun s t ↦ ?_⟩
  -- a tuple which contains all parameters, and whose length codes the requests
  obtain ⟨w, hw₁, hw₂⟩ : ∃ w : List X, (∀ p ∈ s, ∀ x ∈ p.1, x ∈ w) ∧ ∀ l ∈ t, ∀ x ∈ l, x ∈ w :=
    ⟨s.flatMap Prod.fst ++ t.flatten, fun p hp x hx ↦ List.mem_append_left _
      (List.mem_flatMap.mpr ⟨p, hp, hx⟩), fun l hl x hx ↦ List.mem_append_right _
      (List.mem_flatten.mpr ⟨l, hl, hx⟩)⟩
  obtain ⟨q₀, hq₀⟩ := exists_names_list hw₁
  obtain ⟨r₀, hr₀⟩ := exists_names_list (β := Unit) (s := t.map fun l ↦ (l, ())) (w := w)
    fun p hp x hx ↦ by
      obtain ⟨l, hl, rfl⟩ := List.mem_map.mp hp
      exact hw₂ l hl x hx
  replace hq₀ := hq₀ d id
  replace hr₀ := hr₀ d id
  simp only [List.map_id, List.map_id_fun', id] at hq₀ hr₀
  let r := r₀.map Prod.fst
  have hr : r.map (List.map (look d w)) = t := by
    have := congrArg (List.map Prod.fst) hr₀
    simpa [r, Function.comp_def] using this
  let N := Nat.pair w.length (encode (q₀, r))
  let l := w ++ List.replicate (N - w.length) (d 0)
  have hl : l.length = N := by
    have := Nat.left_le_pair w.length (encode (q₀, r))
    simp only [l, List.length_append, List.length_replicate]
    omega
  have hlw : l.take l.length.unpair.1 = w := by
    rw [hl]
    simp [N, l]
  have hlr : reqs β l.length = (q₀, r) := by
    rw [hl]
    simp [N, reqs]
  obtain ⟨J, hJ⟩ := hSG l
  let q := max r.length (Q J)
  obtain ⟨J', hJ'⟩ := hQu q
  -- the chosen element
  have hreq : Req d R g v Q w (q₀, r) q (sel d R g v Q w (q₀, r) q) := by
    have hlim' (c : List X × ℕ) : ∃ p : List X × β, ∀ k,
        R p.1 (p.2, k) → g c.1 c.2 k = v c.1 c.2 :=
      let ⟨z, n, h⟩ := hlim c.1 c.2
      ⟨(z, n), h⟩
    have hex : ∃ k, Req d R g v Q w (q₀, r) q k := by
      by_cases hne : Nonempty (List X × β)
      swap
      · refine ⟨0, fun p _ ↦ (hne ⟨([], p.2)⟩).elim, fun u _ j _ ↦ ?_⟩
        obtain ⟨p, -⟩ := hlim' (u.map (look d w), j)
        exact (hne ⟨p⟩).elim
      choose! f hf using hlim'
      obtain ⟨k, hk⟩ := hc (s ++ ((t ×ˢ List.range J').map f))
      refine ⟨k, fun p hp ↦ hk (p.1.map (look d w), p.2)
        (List.mem_append_left _ ?_), fun u hu j hj e he ↦ ?_⟩
      · rw [← hq₀]
        exact List.mem_map_of_mem (f := fun p : List (ℕ ⊕ ℕ) × β ↦
          (p.1.map (look d w), p.2)) hp
      · rw [← he]
        refine (hf (u.map (look d w), j) k (hk _ (List.mem_append_right _
          (List.mem_map_of_mem (List.pair_mem_product.mpr ⟨?_, List.mem_range.mpr ?_⟩))))).symm
        · rw [← hr]
          exact List.mem_map_of_mem hu
        · by_contra h
          exact absurd (hQm (not_lt.mp h)) (not_le.mpr (hj.trans_lt hJ'))
    rcases sel_eq_iff.mp (rfl : sel d R g v Q w (q₀, r) q = _) with h | h
    · exact h.1
    · exact (hex.elim h.1).elim
  refine ⟨sel d R g v Q w (q₀, r) q, fun p hp ↦ ?_, fun u hu j ↦ ?_⟩
  · rw [← hq₀] at hp
    obtain ⟨p, hp', rfl⟩ := List.mem_map.mp hp
    exact hreq.1 p hp'
  · rw [← hr] at hu
    obtain ⟨c, hcr, rfl⟩ := List.mem_map.mp hu
    rcases le_or_gt (Q j) q with hj | hj
    · exact .inl (hreq.2 c hcr j hj _ rfl).symm
    · obtain ⟨a, ha, rfl⟩ := List.getElem_of_mem hcr
      have haq : a < Q j := ha.trans_le ((le_max_left _ _).trans hj.le)
      have hi : a * Q j + q < Q j * Q j := by
        calc a * Q j + q < a * Q j + Q j := Nat.add_lt_add_left hj _
          _ = (a + 1) * Q j := by ring
          _ ≤ Q j * Q j := Nat.mul_le_mul_right _ haq
      have hQ0 : 0 < Q j := (Nat.zero_le _).trans_lt hj
      have hjJ : J ≤ j := by
        by_contra h
        exact absurd ((hQm (not_le.mp h).le).trans (le_max_right r.length _)) (not_le.mpr hj)
      refine .inr ⟨G l j, hJ j hjJ, _, hi, (hGe l j _ hi).trans ?_⟩
      have h1 : (a * Q j + q) / Q j = a := by
        rw [Nat.mul_comm, Nat.mul_add_div hQ0, Nat.div_eq_of_lt hj, Nat.add_zero]
      have h2 : (a * Q j + q) % Q j = q := by
        rw [Nat.mul_comm, Nat.mul_add_mod, Nat.mod_eq_of_lt hj]
      simp only [entry, h1, h2, hlr, hlw, List.getElem?_eq_getElem ha, Option.elim_some]

end TopologyByExample.EightModels.Trees
