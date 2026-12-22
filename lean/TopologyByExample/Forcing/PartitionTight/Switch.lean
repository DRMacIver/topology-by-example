/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Arithmetic
public import TopologyByExample.Forcing.PartitionTight.Labels

/-!
# Switching to another tree

Suppose that a family of sets of natural numbers is closed under arithmetical definitions and that
every positive tree in it meets a given line. Let `T` be a tree in the family which meets the line
above a node, and suppose that the family contains a positive tree `D w` above every node `w` of
`T`. Then one of the trees `D w` meets the line above its root `w`, where `w` is a long node of `T`
on the line. For the proof we consider a tree whose labels record nodes of all trees `D w` with
small `w`. The marks on the line tell which `w` have to be considered.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

variable {C Ω b : ZFSet.{u}} {ℓ : Line.{u}} {𝒩 : Set (Set ℕ)} {T : Set Node} {w₀ : Node}
  {D : Node → Set Node}

/-- The set of codes of a tree, in both forms. -/
theorem ar_iff {S : Set Node} : Ar 𝒩 (· ∈ S) ↔ Encodable.encode '' S ∈ 𝒩 := by
  unfold Ar
  have : {n | ∃ a : Node, Encodable.decode n = some a ∧ a ∈ S} = Encodable.encode '' S := by
    ext n
    constructor
    · rintro ⟨a, ha, hS⟩
      refine ⟨a, hS, ?_⟩
      have h : (Denumerable.toEncodable : Encodable (List ℕ)) = Primcodable.toEncodable := rfl
      have := @Denumerable.decode_eq_ofNat (List ℕ) _ n
      have h2 : Denumerable.ofNat (List ℕ) n = a := Option.some.inj (this.symm.trans ha)
      rw [← h2]
      exact Denumerable.encode_ofNat n
    · rintro ⟨a, hS, rfl⟩
      exact ⟨a, Encodable.encodek a, hS⟩
  rw [this]

/-- Parts of labels are arithmetical. -/
theorem ar_part (h𝒩 : ArithClosed 𝒩) : Ar 𝒩 (fun p : ℕ × ℕ ↦ Part p.1 p.2) :=
  Ar.of_iff (R := fun p : ℕ × ℕ ↦ mark p.1 = mark p.2 ∧ strs p.1 ⊆ strs p.2 ∧ p.1 ≤ p.2)
    (by arith h𝒩 [primrec_mark, primrec_strs]) fun _ ↦
    ⟨fun h ↦ ⟨h.1, h.2.1, h.2.2⟩, fun h ↦ ⟨h.mark, h.strs, h.le⟩⟩

/-- The pairs of nodes recorded by a label. -/
private def runs (x : ℕ) : List (Node × Node) :=
  (Encodable.decode (extra x).unpair.1).getD []

private theorem primrec_runs : Primrec runs :=
  Primrec.option_getD.comp (Primrec.decode.comp (Primrec.fst.comp (Primrec.unpair.comp
    primrec_extra))) (Primrec.const _)

/-- The label `c` at level `i` records extensions of the pairs in `r` and also extensions of all
nodes of `T` of length `i` whose code is at most the mark of `c`. -/
private structure Rec (T : Set Node) (D : Node → Set Node) (w₀ : Node) (r : List (Node × Node))
    (i c : ℕ) : Prop where
  old : ∀ p, p ∈ r → ∃ x, (p.1, p.2 ++ [x]) ∈ runs c
  new : ∀ w, w ∈ T → w₀ <+: w → w.length = i → Encodable.encode w ≤ mark c →
    ∃ x, (w, w ++ [x]) ∈ runs c
  sound : ∀ p, p ∈ runs c → (p.1 ∈ T ∧ w₀ <+: p.1 ∧ p.2 ∈ D p.1) ∧
    ∃ u x, p.2 = u ++ [x] ∧ u.length = i ∧ p.1 <+: u ∧ Part x c

private def before (c : Node) (i : ℕ) : List (Node × Node) :=
  if i = 0 then [] else runs ((c[i - 1]?).getD 0)

private theorem primrec_before : Primrec (fun p : Node × ℕ ↦ before p.1 p.2) :=
  Primrec.ite (Primrec.eq.comp .snd (.const 0)) (.const _) (primrec_runs.comp
    (Primrec.option_getD.comp (Primrec.list_getElem?.comp .fst
      (Primrec.nat_sub.comp .snd (.const 1))) (.const 0)))

/-- The tree of records. -/
private def Records (T : Set Node) (D : Node → Set Node) (w₀ : Node) : Set Node :=
  {c | ∀ i x, c[i]? = some x → Rec T D w₀ (before c i) i x}

private theorem ar_records (h𝒩 : ArithClosed 𝒩) (hT : Ar 𝒩 (· ∈ T))
    (hD : Ar 𝒩 (fun p : Node × Node ↦ p.2 ∈ D p.1)) : Ar 𝒩 (· ∈ Records T D w₀) := by
  have h0 (p : (Node × ℕ) × ℕ) : Rec T D w₀ (before p.1.1 p.1.2) p.1.2 p.2 ↔
      (∀ q : Node × Node, q ∈ before p.1.1 p.1.2 → ∃ x, (q.1, q.2 ++ [x]) ∈ runs p.2) ∧
      (∀ w : Node, w ∈ T → w₀ <+: w → w.length = p.1.2 → Encodable.encode w ≤ mark p.2 →
        ∃ x, (w, w ++ [x]) ∈ runs p.2) ∧
      ∀ q : Node × Node, q ∈ runs p.2 → (q.1 ∈ T ∧ w₀ <+: q.1 ∧ q.2 ∈ D q.1) ∧
        ∃ u : Node, ∃ x, q.2 = u ++ [x] ∧ u.length = p.1.2 ∧ q.1 <+: u ∧ Part x p.2 :=
    ⟨fun h ↦ ⟨h.old, h.new, h.sound⟩, fun h ↦ ⟨h.1, h.2.1, h.2.2⟩⟩
  have h1 : Ar 𝒩 (fun p : (Node × ℕ) × ℕ ↦ Rec T D w₀ (before p.1.1 p.1.2) p.1.2 p.2) := by
    refine Ar.of_iff ?_ fun p ↦ (h0 p).symm
    have h2 := primrec_before
    have h3 := ar_part h𝒩
    refine .and h𝒩 ?_ (.and h𝒩 ?_ ?_)
    · refine .all h𝒩 (.imp h𝒩 (.listMem h𝒩 .snd (h2.comp (Primrec.fst.comp .fst))) ?_)
      arith h𝒩 [primrec_runs]
    · arith h𝒩 [primrec_runs, primrec_mark, hT]
    · refine .all h𝒩 (.imp h𝒩 (by arith h𝒩 [primrec_runs]) (.and h𝒩 (.and h𝒩
        (by arith h𝒩 [hT]) (.and h𝒩 (by arith h𝒩) (hD.comp h𝒩 .snd))) ?_))
      refine .ex h𝒩 (.ex h𝒩 (.and h𝒩 (by arith h𝒩) (.and h𝒩 (by arith h𝒩) (.and h𝒩
        (by arith h𝒩) ?_))))
      exact h3.comp h𝒩 (f := fun q : ((((Node × ℕ) × ℕ) × (Node × Node)) × Node) × ℕ ↦
        (q.2, q.1.1.1.2)) (by arith h𝒩)
  refine Ar.of_iff (R := fun c : Node ↦ ∀ i x, c[i]? = some x →
    Rec T D w₀ (before c i) i x) (.all h𝒩 (.all h𝒩 (.imp h𝒩 (by arith h𝒩) h1))) fun _ ↦ Iff.rfl

private theorem before_append {c : Node} {i x : ℕ} (hi : i ≤ c.length) :
    before (c ++ [x]) i = before c i := by
  unfold before
  split_ifs with h
  · rfl
  · rw [List.getElem?_append_left (by omega)]

private theorem before_length {c : Node} (hc : c ∈ Records T D w₀) {p : Node × Node}
    (hp : p ∈ before c c.length) : (p.1 ∈ T ∧ w₀ <+: p.1 ∧ p.2 ∈ D p.1) ∧ p.1 <+: p.2 ∧
      p.2.length = c.length := by
  unfold before at hp
  split_ifs at hp with h
  · simp at hp
  have h1 : c[c.length - 1]? = some c[c.length - 1] := List.getElem?_eq_getElem (by omega)
  rw [h1, Option.getD_some] at hp
  obtain ⟨h2, u, x, h3, h4, h5, -⟩ := (hc _ _ h1).sound p hp
  refine ⟨h2, h3 ▸ h5.trans (List.prefix_append _ _), ?_⟩
  rw [h3, List.length_append, h4]
  simp
  omega

private theorem positive_records (hD : ∀ w ∈ T, w₀ <+: w → Positive C Ω (D w) w) :
    Positive C Ω (Records T D w₀) [] := by
  refine ⟨fun i x h ↦ by simp at h, fun c x _ h i y hy ↦ ?_, fun c hc _ b hb m ↦ ?_⟩
  · have hi := (List.getElem?_eq_some_iff.mp hy).1
    have := h i y (by rw [List.getElem?_append_left hi, hy])
    rwa [before_append hi.le] at this
  -- Extend all recorded nodes and all small nodes of the present length.
  classical
  let E : List (Node × Node) := before c c.length ++
    ((List.range (m + 1)).filterMap fun n ↦ (Encodable.decode n : Option Node)).filterMap
      fun w ↦ if w ∈ T ∧ w₀ <+: w ∧ w.length = c.length then some (w, w) else none
  have hE (p) (hp : p ∈ E) : (p.1 ∈ T ∧ w₀ <+: p.1 ∧ p.2 ∈ D p.1) ∧ p.1 <+: p.2 ∧
      p.2.length = c.length := by
    rcases List.mem_append.mp hp with hp | hp
    · exact before_length hc hp
    · obtain ⟨w, -, hw⟩ := List.mem_filterMap.mp hp
      split_ifs at hw with h
      obtain rfl := Option.some.inj hw
      exact ⟨⟨h.1, h.2.1, (hD _ h.1 h.2.1).root⟩, List.prefix_rfl, h.2.2⟩
  have hex (p) (hp : p ∈ E) : ∃ x, Good C b m x ∧ p.2 ++ [x] ∈ D p.1 := by
    obtain ⟨⟨h1, h2, h3⟩, h4, -⟩ := hE p hp
    exact (hD _ h1 h2).ext _ h3 h4 b hb m
  choose! f hf using hex
  obtain ⟨y, hym, hye, hys, hyp⟩ := exists_label m
    (Encodable.encode (E.map fun p ↦ (p.1, p.2 ++ [f p]))) (E.map f) fun x hx ↦ by
      obtain ⟨p, hp, rfl⟩ := List.mem_map.mp hx
      exact (hf p hp).1.1
  have hr : runs y = E.map fun p ↦ (p.1, p.2 ++ [f p]) := by simp [runs, hye]
  refine ⟨y, ⟨hym, fun s hs ↦ ?_⟩, fun i x hx ↦ ?_⟩
  · obtain ⟨x, hx, hs⟩ := hys s hs
    obtain ⟨p, hp, rfl⟩ := List.mem_map.mp hx
    exact (hf p hp).1.2 s hs
  rcases lt_or_ge i c.length with hi | hi
  · rw [before_append hi.le]
    exact hc i x (by rwa [List.getElem?_append_left hi] at hx)
  obtain rfl : i = c.length := by
    have := (List.getElem?_eq_some_iff.mp hx).1
    simp at this
    omega
  obtain rfl : y = x := by simpa using hx
  rw [before_append le_rfl]
  refine ⟨fun p hp ↦ ⟨f p, ?_⟩, fun w hw h0 hl hm ↦ ⟨f (w, w), ?_⟩, fun p hp ↦ ?_⟩
  · rw [hr]
    exact List.mem_map.mpr ⟨p, List.mem_append_left _ hp, rfl⟩
  · rw [hr]
    refine List.mem_map.mpr ⟨(w, w), List.mem_append_right _ (List.mem_filterMap.mpr ⟨w,
      List.mem_filterMap.mpr ⟨Encodable.encode w, ?_, Encodable.encodek w⟩,
        ite_eq_left ⟨hw, h0, hl⟩⟩), rfl⟩
    rw [hym] at hm
    exact List.mem_range.mpr (by omega)
  · rw [hr] at hp
    obtain ⟨q, hq, rfl⟩ := List.mem_map.mp hp
    obtain ⟨⟨h1, h2, -⟩, h4, h5⟩ := hE q hq
    exact ⟨⟨h1, h2, (hf q hq).2⟩, q.2, f q, rfl, h5, h4, hyp _ (List.mem_map.mpr ⟨q, hq, rfl⟩)⟩

/-- Follow a node which entered the records at the level given by its length. -/
private theorem follow {c w : Node} (hc : c ∈ Records T D w₀) {k : ℕ} (hk : k ≤ w.length)
    (hon : On C ℓ k c) (hw : w ∈ T) (h0 : w₀ <+: w)
    (hm : Encodable.encode w ≤ ℓ.num w.length) {j : ℕ} (hj : w.length ≤ j)
    (hjc : j < c.length) : ∃ v, (w, v) ∈ runs c[j] ∧ v.length = j + 1 ∧ On C ℓ w.length v := by
  have hget (i) (hi : i < c.length) : c[i]? = some c[i] := List.getElem?_eq_getElem hi
  have hstep {i x : ℕ} {u : Node} (hi : i < c.length) (hiw : w.length ≤ i)
      (hp : (w, u ++ [x]) ∈ runs c[i]) (hu : u.length = i) (huo : On C ℓ w.length u) :
      On C ℓ w.length (u ++ [x]) := by
    obtain ⟨-, u', x', h3, -, -, h6⟩ := (hc i _ (hget i hi)).sound _ hp
    obtain ⟨rfl, h7⟩ := List.append_inj' h3 rfl
    obtain rfl : x = x' := by simpa using h7
    intro n y hn hy
    rcases lt_or_ge n u.length with h | h
    · exact huo n y hn (by rwa [List.getElem?_append_left h] at hy)
    obtain rfl : n = u.length := by
      have := (List.getElem?_eq_some_iff.mp hy).1
      simp at this
      omega
    obtain rfl : x = y := by simpa using hy
    have := hon u.length _ (by omega) (hget _ (hu ▸ hi))
    subst hu
    exact ⟨this.1.part h6, h6.le.trans this.2⟩
  induction j, hj using Nat.le_induction with
  | base =>
    have hg := hon _ _ hk (hget _ hjc)
    obtain ⟨x, hx⟩ := (hc _ _ (hget _ hjc)).new w hw h0 rfl (hg.1.1.symm ▸ hm)
    exact ⟨_, hx, by simp, hstep hjc le_rfl hx rfl fun n y hn hy ↦ by
      have := (List.getElem?_eq_some_iff.mp hy).1
      omega⟩
  | succ j hj ih =>
    obtain ⟨v, hv, hl, ho⟩ := ih (by omega)
    obtain ⟨x, hx⟩ := (hc _ _ (hget _ hjc)).old (w, v) (by
      unfold before
      rw [ite_eq_right (by omega), Nat.add_sub_cancel, hget _ (by omega : j < c.length)]
      exact hv)
    exact ⟨_, hx, by simp [hl], hstep hjc (by omega) hx hl ho⟩

/-- **Switching.** If a tree in the family meets the line and positive trees above its nodes are
given in the family, then one of these trees meets the line above its root. The root can be chosen
arbitrarily long. -/
theorem switch (h𝒩 : ArithClosed 𝒩) (hF : Fast C Ω ℓ 𝒩) (hs : ℓ.Steep C) (hT : Ar 𝒩 (· ∈ T))
    (hTc : ∀ w x, w₀ <+: w → w ++ [x] ∈ T → w ∈ T) (hm : Meets C ℓ T w₀)
    (hD : Ar 𝒩 (fun p : Node × Node ↦ p.2 ∈ D p.1))
    (hDp : ∀ w ∈ T, w₀ <+: w → Positive C Ω (D w) w) (l : ℕ) :
    ∃ w ∈ T, w₀ <+: w ∧ l ≤ w.length ∧ On C ℓ w₀.length w ∧ Meets C ℓ (D w) w := by
  obtain ⟨c₀, -, hc₀⟩ := hF _ (ar_iff.mp (ar_records (w₀ := w₀) h𝒩 hT hD)) (positive_records hDp)
  obtain ⟨j₀, hj₀⟩ := hs w₀
  -- Initial segments of nodes of the tree belong to the tree.
  have htake : ∀ n w, w ∈ T → w₀ <+: w → w₀.length ≤ n → n ≤ w.length → w.take n ∈ T := by
    intro n w hw h0 hn hl
    induction w using List.reverseRecOn with
    | nil => simpa using hw
    | append_singleton w x ih =>
      rcases Nat.lt_or_ge w.length n with h | h
      · rwa [List.take_of_length_le (by simp; omega)]
      have h1 : w₀ <+: w := (List.prefix_of_prefix_length_le h0 (List.prefix_append _ _)
        (by omega))
      rw [List.take_append_of_le_length h]
      exact ih (hTc w x h1 hw) h1 h
  obtain ⟨n, hnj, hnc, hnl, hn0⟩ : ∃ n, j₀ ≤ n ∧ c₀.length ≤ n ∧ l ≤ n ∧ w₀.length ≤ n :=
    ⟨j₀ + c₀.length + l + w₀.length, by omega, by omega, by omega, by omega⟩
  obtain ⟨w', hw', h0, hl, hon⟩ := hm n
  have hwl : (w'.take n).length = n := by simpa using hl
  have hw := htake n w' hw' h0 hn0 hl
  have h0w : w₀ <+: w'.take n := List.prefix_take_iff.mpr ⟨h0, hn0⟩
  have hon' : On C ℓ w₀.length (w'.take n) := hon.prefix (List.take_prefix _ _)
  refine ⟨w'.take n, hw, h0w, hwl.symm ▸ hnl, hon', fun L ↦ ?_⟩
  have hcode := hj₀ _ (hwl.symm ▸ hnj) h0w hon'
  obtain ⟨c, hc, -, hcl, hco⟩ := hc₀ (max L n + 1)
  have hj : (w'.take n).length ≤ max L n := by rw [hwl]; omega
  obtain ⟨v, hv, hvl, hvo⟩ := follow hc (by rwa [hwl]) hco hw h0w hcode hj (by omega)
  obtain ⟨⟨-, -, h3⟩, u, x, h4, -, h6, -⟩ :=
    (hc _ _ (List.getElem?_eq_getElem (by omega))).sound _ hv
  exact ⟨v, h3, by rw [show v = _ from h4]; exact h6.trans (List.prefix_append _ _), by omega, hvo⟩

end TopologyByExample.Forcing.PartitionTight
