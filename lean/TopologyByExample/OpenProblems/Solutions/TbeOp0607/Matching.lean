/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0149.LambdaSet

/-!
# Preserving a section of the split Cantor space

We adapt the back-and-forth proof from `TbeOp0149.Fusion`, written by Claude (Anthropic's
AI model) working under the direction of Lucas Wiman. We require the homeomorphisms to
preserve the unsplit and right-hand points whose bases do not end in ones. Swapping fans
preserves this property away from the two corners, so we only use corners of this kind.
We also fix the left endpoint throughout. The complementary points must be frozen in
both directions to guarantee that the limit still preserves the section.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace PiNat
open TopologyByExample.OpenProblems.Solutions.TbeOp0149

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0607

variable {Y : Set Cantor}

/-- The all-zero endpoint. -/
def first (Y : Set Cantor) : Space Y := mk (fun _ ↦ false) true

/-- Sequences which end in ones. -/
def evOne : Set Cantor := {x | TailEq x fun _ ↦ true}

/-- The right section, including the all-zero endpoint. -/
def right (Y : Set Cantor) : Set (Space Y) :=
  {p | side p = true ∧ base p ∉ evOne}

/-- The section over the open interval. -/
def sectionSet (Y : Set Cantor) : Set (Space Y) := right Y \ {first Y}

/-- The canonical upper representative has the right side at every base. -/
theorem side_true (x : Cantor) : side (mk (Y := Y) x true) = true := by
  by_cases hx : x ∈ Y
  · exact side_mk true hx
  · simp [side, hx]

private theorem right_repl (hs : TailSaturated Y) (m : ℕ) (t : Cantor) (n : ℕ)
    (q : Space Y) : R m t n q ∈ right Y ↔ q ∈ right Y := by
  have ht := tailEq_base_R m t n q
  have h : side (R m t n q) = side q := by
    by_cases hq : base q ∈ Y
    · exact side_R hs hq
    · have hr := mt (repl_mem_iff hs m t n (base q)).mp hq
      simp [side, hq, hr]
  have ht1 : base (R m t n q) ∈ evOne ↔ base q ∈ evOne := by
    change TailEq _ (fun _ ↦ true) ↔ TailEq _ (fun _ ↦ true)
    exact ⟨fun hh ↦ ht.symm.trans hh, fun hh ↦ ht.trans hh⟩
  exact and_congr (by rw [h]) (not_congr ht1)

private theorem fan_right (hs : TailSaturated Y) {a b q : Space Y} {k l : ℕ}
    {e : J a k ≃ J b l} (ha : a ∈ right Y) (hb : b ∈ right Y) (hq : q ∈ N a k) :
    fanMap a b k l e q ∈ right Y ↔ q ∈ right Y := by
  rcases mem_N_iff.1 hq with rfl | ⟨j, hj, hqj⟩
  · rw [fanMap_corner]
    exact iff_of_true hb ha
  · rw [fanMap_cone hqj hj]
    exact right_repl hs _ _ _ _

private theorem swap_right (hs : TailSaturated Y) {a b : Space Y} {k l : ℕ}
    {e : J a k ≃ J b l} {hd : Disjoint (N a k) (N b l)} (ha : a ∈ right Y)
    (hb : b ∈ right Y) (q : Space Y) : swap hs a b k l e hd q ∈ right Y ↔ q ∈ right Y := by
  change swapFun a b k l e q ∈ _ ↔ _
  by_cases h : q ∈ N a k
  · rw [swapFun, ite_eq_left h]
    exact fan_right hs ha hb h
  · rw [swapFun, ite_eq_right h]
    split
    · exact fan_right hs hb ha ‹_›
    · exact Iff.rfl

variable {H D E : Set (Space Y)}

private def Safe (s : Stage H D E) : Prop := ∀ q, s.e q ∈ right Y ↔ q ∈ right Y

private theorem Safe.flip {s : Stage H D E} (h : Safe s) : Safe s.flip := by
  intro y
  simpa [Stage.flip] using (h (s.e.symm y)).symm

private def Stable (H : Set (Space Y)) : Prop :=
  H ⊆ right Y ∧ ∀ ⦃q r⦄, TailEq (base q) (base r) → q ∈ H → r ∈ right Y → r ∈ H

private theorem safe_swap (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hH : Stable H)
    {a b : Space Y} {k : ℕ} (hb : b ∈ N a k) (hba : b ≠ a) (haH : a ∈ H) (hbH : b ∈ H) :
    ∃ m : Space Y ≃ₜ Space Y, m a = b ∧ EqOn m id (N a k)ᶜ ∧ (∀ q, m q ∈ H ↔ q ∈ H) ∧
      (∀ q, m q ∈ right Y ↔ q ∈ right Y) := by
  obtain ⟨k0, -, hk0⟩ := (nhds_basis_N a).mem_iff.1
    (isOpen_compl_singleton.mem_nhds (Ne.symm hba) : {b}ᶜ ∈ 𝓝 a)
  set k₁ := max k k0
  have hbk : b ∉ N a k₁ := fun h ↦ hk0 (N_anti a (le_max_right _ _) h) rfl
  have hO : IsOpen ((N a k₁)ᶜ ∩ N a k) := (isClosed_N a k₁).isOpen_compl.inter (isOpen_N a k)
  obtain ⟨k₂, -, hk₂⟩ := (nhds_basis_N b).mem_iff.1 (hO.mem_nhds ⟨hbk, hb⟩)
  have hd : Disjoint (N a k₁) (N b k₂) :=
    disjoint_left.2 fun q h1 h2 ↦ (hk₂ h2).1 h1
  obtain ⟨eq⟩ := nonempty_equiv_J hY a b k₁ k₂
  let m := swap hs a b k₁ k₂ eq hd
  have hsupp : EqOn m id (N a k)ᶜ := fun q hq ↦
    swap_eq_self hs hd (fun h ↦ hq (N_anti a (le_max_left _ _) h)) (fun h ↦ hq (hk₂ h).2)
  have hma : m a = b := swap_corner hs hd
  have hmb : m b = a := by
    rw [← hma]
    exact swapFun_involutive hs hd a
  have hm (q : Space Y) : m q ∈ right Y ↔ q ∈ right Y :=
    swap_right hs (hH.1 haH) (hH.1 hbH) _
  refine ⟨m, hma, hsupp, fun q ↦ ?_, hm⟩
  by_cases h1 : q = a
  · subst h1
    rw [hma]
    exact iff_of_true hbH haH
  · by_cases h2 : q = b
    · subst h2
      rw [hmb]
      exact iff_of_true haH hbH
    · have ht := tailEq_swap (e := eq) hs hd h1 h2
      exact ⟨fun h ↦ hH.2 ht h ((hm q).mp (hH.1 h)),
        fun h ↦ hH.2 ht.symm h ((hm q).mpr (hH.1 h))⟩

private theorem safe_move (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hH : Stable H)
    (s : Stage H D E) (hSafe : Safe s) (hEH : E ⊆ H) (hE : Dense E) (hcE : Dense (H \ E))
    (x : Space Y) (hx : x ∈ H) (n : ℕ) :
    ∃ t : Stage H D E, Extends n s t ∧ Safe t ∧ x ∈ t.left := by
  classical
  by_cases hp : x ∈ s.left
  · exact ⟨s, .refl n s, hSafe, hp⟩
  set a := s.e x
  obtain ⟨k0, -, hk0⟩ := (nhds_basis_N x).mem_iff.1 (s.closedL.isOpen_compl.mem_nhds hp)
  set V := N x (max k0 n)
  have hVL : V ⊆ s.leftᶜ := (N_anti x (le_max_left _ _)).trans hk0
  have hVn : ∀ z ∈ V, ∀ i < n, base z i = base x i := fun z hz i hi ↦
    hz.1 i (lt_of_lt_of_le hi (le_max_right _ _))
  let U := s.rightᶜ ∩ base ⁻¹' cylinder (base a) n ∩ s.e.symm ⁻¹' V
  have hu : IsOpen U :=
    (s.closedR.isOpen_compl.inter ((isOpen_cylinder (E := fun _ ↦ Bool) _ _).preimage
      continuous_base)).inter ((isOpen_N _ _).preimage s.e.symm.continuous)
  have hau : a ∈ U := by
    refine ⟨⟨fun h ↦ hp ((s.paired x).1 h), self_mem_cylinder _ _⟩, ?_⟩
    change s.e.symm (s.e x) ∈ V
    simp only [Homeomorph.symm_apply_apply]
    exact mem_N_self _ _
  obtain ⟨k, -, hk⟩ := (nhds_basis_N a).mem_iff.1 (hu.mem_nhds hau)
  set W := N a k
  have hWo : IsOpen (W \ {a}) := (isOpen_N a k).sdiff isClosed_singleton
  obtain ⟨b, ⟨hbW, hba⟩, hbH, hcolor⟩ : ∃ b ∈ W \ {a}, b ∈ H ∧ (x ∈ D ↔ b ∈ E) := by
    by_cases hd : x ∈ D
    · obtain ⟨b, hw, he⟩ := hE.inter_open_nonempty _ hWo (nonempty_N_diff hY a k)
      exact ⟨b, hw, hEH he, iff_of_true hd he⟩
    · obtain ⟨b, hw, hh, he⟩ := hcE.inter_open_nonempty _ hWo (nonempty_N_diff hY a k)
      exact ⟨b, hw, hh, iff_of_false hd he⟩
  have haH : a ∈ H := (s.orbit_ok x).2 hx
  obtain ⟨m, hxb, hm, hmH, hmR⟩ := safe_swap hs hY hH hbW hba haH hbH
  have him : EqOn m.symm id Wᶜ := by
    intro z hz
    exact m.symm_apply_eq.mpr (hm hz).symm
  have fixedR {z : Space Y} (hz : z ∈ s.right) : m z = z :=
    hm (fun h ↦ (hk h).1.1 hz)
  have imR {z : Space Y} (hz : z ∈ s.right) : m.symm z = z :=
    him (fun h ↦ (hk h).1.1 hz)
  have pairedR (z : Space Y) : m z ∈ s.right ↔ z ∈ s.right := by
    refine ⟨fun h ↦ ?_, fun h ↦ (fixedR h).symm ▸ h⟩
    rwa [← imR h, Homeomorph.symm_apply_apply] at h
  let g := s.e.trans m
  have hgx : g x = b := hxb
  let t : Stage H D E := {
    e := g
    left := insert x s.left
    right := insert b s.right
    closedL := isClosed_singleton.union s.closedL
    closedR := isClosed_singleton.union s.closedR
    paired := fun z ↦ by
      simp only [mem_insert_iff, ← hgx, EmbeddingLike.apply_eq_iff_eq]
      exact or_congr Iff.rfl ((pairedR _).trans (s.paired z))
    orbit_ok := fun z ↦ (hmH _).trans (s.orbit_ok z)
    color := fun z hz hh ↦ by
      rcases hz with rfl | hz
      · simpa only [hgx] using hcolor
      · change z ∈ D ↔ m (s.e z) ∈ E
        rw [fixedR ((s.paired _).2 hz)]
        exact s.color z hz hh }
  refine ⟨t, ⟨subset_insert _ _, subset_insert _ _, fun z hz ↦ fixedR ((s.paired _).2 hz),
    fun z hz ↦ congrArg s.e.symm (imR hz), ?_, ?_, ?_, ?_⟩, fun z ↦ (hmR _).trans (hSafe z),
    mem_insert _ _⟩
  · intro z i hi
    change base (m (s.e z)) i = base (s.e z) i
    by_cases hz : s.e z ∈ W
    · exact ((hk (moves_inside hm hz)).1.2 i hi).trans ((hk hz).1.2 i hi).symm
    · rw [show m (s.e z) = s.e z from hm hz]
  · intro z i hi
    change base (s.e.symm (m.symm z)) i = base (s.e.symm z) i
    by_cases hz : z ∈ W
    · exact (hVn _ (hk (moves_inside him hz)).2 i hi).trans (hVn _ (hk hz).2 i hi).symm
    · rw [show m.symm z = z from him hz]
  · rintro v ⟨r, hr, hrv⟩ z
    change coord (m (s.e z)) v = coord (s.e z) v
    by_cases hz : s.e z ∈ W
    · exact coord_const₂ ⟨r, hrv, fun h ↦ (hk h).1.1 hr⟩ (moves_inside hm hz) hz
    · rw [show m (s.e z) = s.e z from hm hz]
  · rintro v ⟨r, hr, hrv⟩ z
    change coord (s.e.symm (m.symm z)) v = coord (s.e.symm z) v
    by_cases hz : z ∈ W
    · exact coord_const₂ ⟨r, hrv, fun h ↦ hVL h hr⟩ (hk (moves_inside him hz)).2 (hk hz).2
    · rw [show m.symm z = z from him hz]

private theorem safe_freeze (s : Stage H D E) (hs : Safe s) (n : ℕ) (K : Set (Space Y))
    (hc : IsClosed K) (hd : Disjoint K H) :
    ∃ t : Stage H D E, Extends n s t ∧ Safe t ∧ K ⊆ t.left ∧ K ⊆ t.right := by
  let t : Stage H D E := {
    e := s.e
    left := s.left ∪ K ∪ s.e ⁻¹' K
    right := s.right ∪ s.e.symm ⁻¹' K ∪ K
    closedL := (s.closedL.union hc).union (hc.preimage s.e.continuous)
    closedR := (s.closedR.union (hc.preimage s.e.symm.continuous)).union hc
    paired := fun x ↦ by simp [s.paired]
    orbit_ok := s.orbit_ok
    color := fun x hx hh ↦ by
      rcases hx with (h | h) | h
      · exact s.color x h hh
      · exact (Set.disjoint_left.mp hd h hh).elim
      · exact (Set.disjoint_left.mp hd h ((s.orbit_ok _).2 hh)).elim }
  exact ⟨t, ⟨fun _ h ↦ Or.inl (Or.inl h), fun _ h ↦ Or.inl (Or.inl h), fun _ _ ↦ rfl,
    fun _ _ ↦ rfl, fun _ _ _ ↦ rfl, fun _ _ _ ↦ rfl, fun _ _ _ ↦ rfl, fun _ _ _ ↦ rfl⟩,
    hs, fun _ h ↦ Or.inl (Or.inr h), fun _ h ↦ Or.inr h⟩

private theorem safe_advance (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hH : Stable H)
    (s : Stage H D E) (hSafe : Safe s) (hD : Dense D) (hE : Dense E) (hdH : D ⊆ H) (heH : E ⊆ H)
    (hcD : Dense (H \ D)) (hcE : Dense (H \ E)) (x : Space Y) (hx : x ∈ H) (n : ℕ)
    (K : Set (Space Y)) (hc : IsClosed K) (hk : Disjoint K H) :
    ∃ t : Stage H D E, Extends n s t ∧ Safe t ∧ x ∈ t.left ∧ x ∈ t.right ∧
      K ⊆ t.left ∧ K ⊆ t.right := by
  obtain ⟨u, hsu, hu, hxu⟩ := safe_move hs hY hH s hSafe heH hE hcE x hx n
  obtain ⟨v, huv, hv, hxv⟩ := safe_move hs hY hH u.flip hu.flip hdH hD hcD x hx n
  obtain ⟨t, hvt, ht, hkl, hkr⟩ := safe_freeze v.flip hv.flip n K hc hk
  exact ⟨t, (hsu.trans huv.flip).trans hvt, ht, hvt.left (huv.right hxu), hvt.right hxv, hkl, hkr⟩

private theorem countable_bases {G : Set Cantor} (hg : G.Countable) :
    (base (Y := Y) ⁻¹' G).Countable := by
  refine ((hg.prod (countable_univ (α := Bool))).image
    fun p : Cantor × Bool ↦ mk (Y := Y) p.1 p.2).mono fun q hq ↦ ?_
  exact ⟨(base q, side q), ⟨hq, trivial⟩, mk_base_side q⟩

private theorem left_point {q : Space Y} (hq : q ∉ right Y) :
    base q ∈ evOne ∨ base q ∈ Y := by
  by_cases hy : base q ∈ Y
  · exact Or.inr hy
  · exact Or.inl (by_contra fun hn ↦ hq ⟨by simp [side, hy], hn⟩)

/-- Match two dense sets in the section while preserving it and fixing the first point. -/
theorem match_section (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hL : LambdaPrime Y)
    (hD : Dense D) (hcD : D.Countable) (hd : D ⊆ sectionSet Y)
    (hE : Dense E) (hcE : E.Countable) (he : E ⊆ sectionSet Y) :
    ∃ h : Space Y ≃ₜ Space Y, h '' D = E ∧ ∀ x, h x ∈ sectionSet Y ↔ x ∈ sectionSet Y := by
  classical
  have : Nonempty (Space Y) := ⟨first Y⟩
  -- Use a countable union of tail classes with a spare class for each complement.
  set B := insert (fun _ ↦ true) (base '' (D ∪ E))
  have hB : B.Countable := ((hcD.union hcE).image _).insert _
  set S := {y | ∃ x ∈ B, TailEq y x}
  have hS : S.Countable := by
    have : S = ⋃ x ∈ B, {y | TailEq y x} := by ext; simp [S]
    rw [this]
    exact hB.biUnion fun x _ ↦ countable_tailClass x
  obtain ⟨x₀, hx₀⟩ := exists_not_mem_of_countable hS
  set G := S ∪ {y | TailEq y x₀}
  have hG : G.Countable := hS.union (countable_tailClass x₀)
  let H := (base ⁻¹' G) ∩ right Y
  have hH : Stable H := by
    refine ⟨inter_subset_right, fun q r hqr hq hr ↦ ⟨?_, hr⟩⟩
    rcases hq.1 with ⟨x, hx, hqx⟩ | hq
    · exact Or.inl ⟨x, hx, hqr.symm.trans hqx⟩
    · exact Or.inr (hqr.symm.trans hq)
  have hdH : D ⊆ H := fun q hq ↦
    ⟨Or.inl ⟨base q, Or.inr ⟨q, Or.inl hq, rfl⟩, TailEq.refl _⟩, (hd hq).1⟩
  have heH : E ⊆ H := fun q hq ↦
    ⟨Or.inl ⟨base q, Or.inr ⟨q, Or.inr hq, rfl⟩, TailEq.refl _⟩, (he hq).1⟩
  have hdense := dense_image_mk (Y := Y) hY (tailClass_meets_cone x₀) true
  have hextra (y) (hy : TailEq y x₀) : mk (Y := Y) y true ∈ H \ (D ∪ E) := by
    exact ⟨⟨Or.inr hy, side_true _, fun h ↦ hx₀ ⟨_, Or.inl rfl, hy.symm.trans h⟩⟩,
      fun h ↦ hx₀ ⟨_, Or.inr ⟨_, h, rfl⟩, hy.symm⟩⟩
  have h0 : Dense (H \ D) := hdense.mono (by
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨(hextra y hy).1, fun h ↦ (hextra y hy).2 (Or.inl h)⟩)
  have h1 : Dense (H \ E) := hdense.mono (by
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨(hextra y hy).1, fun h ↦ (hextra y hy).2 (Or.inr h)⟩)
  have hc := countable_bases (Y := Y) hG
  have hHc : H.Countable := hc.mono inter_subset_left
  have := hHc.to_subtype
  have := (hD.nonempty.mono hdH).to_subtype
  obtain ⟨p, hp⟩ := exists_surjective_nat H
  obtain ⟨K, hKc, hKd, hKY⟩ := hL G hG
  -- The countably many omitted points over G are frozen one at a time.
  let L := (base ⁻¹' G) \ right Y
  have hLn : L.Nonempty :=
    ⟨mk (fun _ ↦ true) true, Or.inl ⟨_, Or.inl rfl, TailEq.refl _⟩,
      fun h ↦ h.2 (TailEq.refl _)⟩
  obtain ⟨bad, hbad⟩ := (show L.Countable from hc.mono sdiff_subset).exists_eq_range hLn
  let KX (j : ℕ) : Set (Space Y) := base ⁻¹' K j ∪ {bad j}
  have hKXc (j : ℕ) : IsClosed (KX j) :=
    ((hKc j).preimage continuous_base).union isClosed_singleton
  have hdis (j : ℕ) : Disjoint (KX j) H := by
    refine disjoint_left.2 ?_
    rintro q (hq | rfl) hh
    · exact disjoint_left.1 (hKd j) hq hh.1
    · exact (show bad j ∈ L by rw [hbad]; exact mem_range_self _).2 hh.2
  let init : Stage H D E := {
    e := Homeomorph.refl _
    left := {first Y}
    right := {first Y}
    closedL := isClosed_singleton
    closedR := isClosed_singleton
    paired := fun _ ↦ Iff.rfl
    orbit_ok := fun _ ↦ Iff.rfl
    color := fun _ hz _ ↦ iff_of_false (fun h ↦ (hd h).2 hz) (fun h ↦ (he h).2 hz) }
  have step (n : ℕ) (s : {s : Stage H D E // Safe s}) :
      ∃ t : {t : Stage H D E // Safe t}, Extends n s.val t.val ∧
      (p n).val ∈ t.val.left ∧ (p n).val ∈ t.val.right ∧ KX n ⊆ t.val.left ∧
      KX n ⊆ t.val.right := by
    obtain ⟨t, ht, ht', ht''⟩ := safe_advance hs hY hH s.val s.property hD hE hdH heH h0 h1
      (p n).val (p n).property n (KX n) (hKXc n) (hdis n)
    exact ⟨⟨t, ht'⟩, ht, ht''⟩
  let Sₙ : ℕ → {s : Stage H D E // Safe s} :=
    Nat.rec ⟨init, fun _ ↦ Iff.rfl⟩ fun n t ↦ (step n t).choose
  let s (n : ℕ) := (Sₙ n).val
  have hn (n : ℕ) := (step n (Sₙ n)).choose_spec
  have ext (n : ℕ) : Extends n (s n) (s (n + 1)) := (hn n).1
  have coverH (x : Space Y) (hx : x ∈ H) : ∃ n, x ∈ (s n).left ∧ x ∈ (s n).right := by
    obtain ⟨n, he⟩ := hp ⟨x, hx⟩
    have hx : (p n).val = x := congrArg Subtype.val he
    exact ⟨n + 1, hx ▸ (hn n).2.1, hx ▸ (hn n).2.2.1⟩
  -- All missing points are frozen, so the limit and its inverse still preserve the section.
  have coverBad (q : Space Y) (hq : q ∉ right Y) : ∃ n, q ∈ (s n).left ∧ q ∈ (s n).right := by
    suffices ∃ j, q ∈ KX j by
      obtain ⟨j, hj⟩ := this
      exact ⟨j + 1, (hn j).2.2.2.1 hj, (hn j).2.2.2.2 hj⟩
    by_cases hg : base q ∈ G
    · obtain ⟨j, rfl⟩ : q ∈ range bad := hbad ▸ (show q ∈ L from ⟨hg, hq⟩)
      exact ⟨j, Or.inr rfl⟩
    · have hy := (left_point hq).resolve_left (fun h ↦ hg (Or.inl ⟨_, Or.inl rfl, h⟩))
      obtain ⟨j, hj⟩ := hKY (base q) hy hg
      exact ⟨j, Or.inl hj⟩
  have coverY (v : Y) : ∃ n, ∃ r, base r = v.val ∧ r ∈ (s n).left ∧ r ∈ (s n).right := by
    obtain ⟨n, h⟩ := coverBad (mk v.val false) (by
      intro h
      exact Bool.false_ne_true ((side_mk false v.property).symm.trans h.1))
    exact ⟨n, _, rfl, h⟩
  -- Once a point over a split base is frozen, its split coordinate stabilizes uniformly.
  choose nY rY hrY hrYL hrYR using coverY
  let Nc : Coord Y → ℕ := Sum.elim (fun i ↦ i + 1) nY
  have hst (c : Coord Y) (m : ℕ) (z : Space Y) (hm : Nc c ≤ m) :
      ((s m).e z).val c = ((s (Nc c)).e z).val c := by
    rcases c with i | v
    · exact (stable_of_succ (fun m ↦ ((s m).e z).val (Sum.inl i)) (fun m ↦ i < m)
        (fun m _ h ↦ by omega) (by simp [Nc]) (fun m h ↦ (ext m).close z i h) hm).1
    · exact (stable_of_succ (fun m ↦ ((s m).e z).val (Sum.inr v)) (fun m ↦ rY v ∈ (s m).right)
        (fun m _ h ↦ (ext m).right h) (hrYR v)
        (fun m h ↦ (ext m).coordFix v ⟨_, h, hrY v⟩ z) hm).1
  have hst' (c : Coord Y) (m : ℕ) (z : Space Y) (hm : Nc c ≤ m) :
      ((s m).e.symm z).val c = ((s (Nc c)).e.symm z).val c := by
    rcases c with i | v
    · exact (stable_of_succ (fun m ↦ ((s m).e.symm z).val (Sum.inl i)) (fun m ↦ i < m)
        (fun m _ h ↦ by omega) (by simp [Nc]) (fun m h ↦ (ext m).invClose z i h) hm).1
    · exact (stable_of_succ (fun m ↦ ((s m).e.symm z).val (Sum.inr v))
        (fun m ↦ rY v ∈ (s m).left) (fun m _ h ↦ (ext m).left h) (hrYL v)
        (fun m h ↦ (ext m).invCoordFix v ⟨_, h, hrY v⟩ z) hm).1
  obtain ⟨f, hf, hfc, hft⟩ := exists_limit (fun n ↦ (s n).e) (fun n ↦ (s n).e.continuous) Nc hst
  obtain ⟨g, hg, hgc, hgt⟩ := exists_limit (fun n ↦ (s n).e.symm)
    (fun n ↦ (s n).e.symm.continuous) Nc hst'
  have hfg : ∀ y, f (g y) = y :=
    limit_left_inv (fun n ↦ (s n).e) Nc hst hfc hgt
  have hgf : ∀ y, g (f y) = y :=
    limit_left_inv (fun n ↦ (s n).e.symm) Nc hst' hgc (by simpa using hft)
  -- On frozen sets the limits agree with the stages.
  have fixL (n : ℕ) {x : Space Y} (hx : x ∈ (s n).left) : f x = (s n).e x := by
    refine tendsto_nhds_unique (hft x) (tendsto_atTop_of_eventually_const (i₀ := n) ?_)
    intro m hm
    exact (stable_of_succ (fun m ↦ (s m).e x) (fun m ↦ x ∈ (s m).left)
      (fun m _ h ↦ (ext m).left h) hx (fun m h ↦ (ext m).fixed h) hm).1
  have fixR (n : ℕ) {y : Space Y} (hy : y ∈ (s n).right) : g y = (s n).e.symm y := by
    refine tendsto_nhds_unique (hgt y) (tendsto_atTop_of_eventually_const (i₀ := n) ?_)
    intro m hm
    exact (stable_of_succ (fun m ↦ (s m).e.symm y) (fun m ↦ y ∈ (s m).right)
      (fun m _ h ↦ (ext m).right h) hy (fun m h ↦ (ext m).invFixed h) hm).1
  let h : Space Y ≃ₜ Space Y := {
    toFun := f
    invFun := g
    left_inv := hgf
    right_inv := hfg
    continuous_toFun := hf
    continuous_invFun := hg }
  have heq : h (first Y) = first Y := fixL 0 (show first Y ∈ (s 0).left from rfl)
  have hr (x : Space Y) : h x ∈ right Y ↔ x ∈ right Y := by
    constructor
    · intro hy
      by_contra hx
      obtain ⟨n, hxl, -⟩ := coverBad x hx
      change f x ∈ right Y at hy
      rw [fixL n hxl] at hy
      exact hx (((Sₙ n).property x).1 hy)
    · intro hx
      by_contra hy
      obtain ⟨n, -, hyr⟩ := coverBad (h x) hy
      have hi : g (h x) ∈ right Y := (hgf x).symm ▸ hx
      rw [fixR n hyr] at hi
      exact hy (((Sₙ n).property.flip (h x)).1 hi)
  refine ⟨h, ?_, fun x ↦ and_congr (hr x) (not_congr ?_)⟩
  case refine_2 =>
    change h x = first Y ↔ x = first Y
    exact ⟨fun h' ↦ h.injective (h'.trans heq.symm), fun h' ↦ h'.symm ▸ heq⟩
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    obtain ⟨n, hxl, -⟩ := coverH x (hdH hx)
    change f x ∈ E
    rw [fixL n hxl]
    exact ((s n).color x hxl (hdH hx)).1 hx
  · intro hy
    obtain ⟨n, -, hyr⟩ := coverH y (heH hy)
    refine ⟨g y, ?_, hfg y⟩
    rw [fixR n hyr]
    have hl : (s n).e.symm y ∈ (s n).left := ((s n).paired _).1 (by simpa using hyr)
    have hH' : (s n).e.symm y ∈ H := ((s n).orbit_ok _).1 (by simpa using heH hy)
    exact ((s n).color _ hl hH').2 (by simpa using hy)

end TopologyByExample.OpenProblems.Solutions.TbeOp0607
