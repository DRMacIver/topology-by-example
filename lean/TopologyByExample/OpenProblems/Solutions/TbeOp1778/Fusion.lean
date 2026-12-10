/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module
public import TopologyByExample.OpenProblems.Solutions.TbeOp1778.Moves

/-!
# Matching two countable dense subsets

Closed subsets on both sides of a finite stage are fixed by every later homeomorphism.
The next change occurs in a window small in both the domain and range coordinates.

The Lean proof in this file was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean; it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1778

private structure Stage (H D E : Set Carrier) where
  e : Carrier ≃ₜ Carrier
  left : Set Carrier
  right : Set Carrier
  closedL : IsClosed left
  closedR : IsClosed right
  paired (x) : e x ∈ right ↔ x ∈ left
  orbit_ok (x) : e x ∈ H ↔ x ∈ H
  color (x) : x ∈ left → x ∈ H → (x ∈ D ↔ e x ∈ E)

private structure Extends {H D E : Set Carrier} (n : ℕ) (s t : Stage H D E) : Prop where
  left : s.left ⊆ t.left
  right : s.right ⊆ t.right
  fixed : EqOn t.e s.e s.left
  invFixed : EqOn t.e.symm s.e.symm s.right
  close (x : Carrier) (i : ℕ) : i < n → (t.e x).val i = (s.e x).val i
  invClose (x : Carrier) (i : ℕ) : i < n → (t.e.symm x).val i = (s.e.symm x).val i

variable {H D E : Set Carrier}

private theorem Extends.refl (n : ℕ) (s : Stage H D E) : Extends n s s :=
  ⟨Subset.rfl, Subset.rfl, fun _ _ ↦ rfl, fun _ _ ↦ rfl, fun _ _ _ ↦ rfl, fun _ _ _ ↦ rfl⟩

private theorem Extends.trans {n : ℕ} {s t u : Stage H D E}
    (a : Extends n s t) (b : Extends n t u) : Extends n s u where
  left := a.left.trans b.left
  right := a.right.trans b.right
  fixed _ hx := (b.fixed (a.left hx)).trans (a.fixed hx)
  invFixed _ hx := (b.invFixed (a.right hx)).trans (a.invFixed hx)
  close x i hi := (b.close x i hi).trans (a.close x i hi)
  invClose x i hi := (b.invClose x i hi).trans (a.invClose x i hi)

private def Stage.flip (s : Stage H D E) : Stage H E D where
  e := s.e.symm
  left := s.right
  right := s.left
  closedL := s.closedR
  closedR := s.closedL
  paired y := by simpa using (s.paired (s.e.symm y)).symm
  orbit_ok y := by simpa using (s.orbit_ok (s.e.symm y)).symm
  color y hy hh := by
    have h := s.color (s.e.symm y) ((s.paired _).mp (by simpa using hy))
      ((s.orbit_ok _).mp (by simpa using hh))
    simpa using h.symm

private theorem Extends.flip {n : ℕ} {s t : Stage H D E} (a : Extends n s t) :
    Extends n s.flip t.flip := ⟨a.right, a.left, a.invFixed, a.fixed, a.invClose, a.close⟩

private theorem moves_inside {f : Carrier ≃ₜ Carrier} {W : Set Carrier}
    (hf : EqOn f id Wᶜ) {x : Carrier} (hx : x ∈ W) : f x ∈ W := by
  by_contra hn
  have he : f (f x) = f x := hf hn
  exact hn ((f.injective he).symm ▸ hx)

private theorem move_step (s : Stage H D E) (hs : Saturated H) (hEH : E ⊆ H)
    (hE : Dense E) (hcE : Dense (H \ E)) (x : Carrier) (hx : x ∈ H) (n : ℕ) :
    ∃ t : Stage H D E, Extends n s t ∧ x ∈ t.left := by
  classical
  by_cases hp : x ∈ s.left
  · exact ⟨s, .refl n s, hp⟩
  let a := s.e x
  let U := s.rightᶜ ∩ window a n ∩ (s.e.symm ⁻¹' window x n)
  have hu : IsOpen U :=
    (s.closedR.isOpen_compl.inter (isOpen_window _ _)).inter
      ((isOpen_window _ _).preimage s.e.symm.continuous)
  have hau : a ∈ U := by
    refine ⟨⟨fun h ↦ hp ((s.paired x).1 h), fun _ _ ↦ rfl⟩, ?_⟩
    change s.e.symm (s.e x) ∈ window x n
    simp only [Homeomorph.symm_apply_apply]
    exact fun _ _ ↦ rfl
  obtain ⟨k, hk⟩ := exists_window hu hau
  let W := window a k
  have haW : a ∈ W := fun _ _ ↦ rfl
  obtain ⟨b, hb, hbH, hcolor⟩ : ∃ b ∈ W, b ∈ H ∧ (x ∈ D ↔ b ∈ E) := by
    by_cases hd : x ∈ D
    · obtain ⟨b, hw, he⟩ := hE.inter_open_nonempty W (isOpen_window _ _) ⟨a, haW⟩
      exact ⟨b, hw, hEH he, iff_of_true hd he⟩
    · obtain ⟨b, hw, hh, he⟩ := hcE.inter_open_nonempty W (isOpen_window _ _) ⟨a, haW⟩
      exact ⟨b, hw, hh, iff_of_false hd he⟩
  let m := move a b
  have hm : EqOn m id Wᶜ := fun _ h ↦ move_fixed hb h
  have him : EqOn m.symm id Wᶜ := by
    intro z hz
    exact m.symm_apply_eq.mpr (hm hz).symm
  have fixedR {z : Carrier} (hz : z ∈ s.right) : m z = z :=
    hm (fun h ↦ (hk h).1.1 hz)
  have imR {z : Carrier} (hz : z ∈ s.right) : m.symm z = z :=
    him (fun h ↦ (hk h).1.1 hz)
  have pairedR (z : Carrier) : m z ∈ s.right ↔ z ∈ s.right := by
    refine ⟨fun h ↦ ?_, fun h ↦ (fixedR h).symm ▸ h⟩
    rwa [← imR h, Homeomorph.symm_apply_apply] at h
  let g := s.e.trans m
  have hg (z : Carrier) : g z ∈ H ↔ z ∈ H :=
    (move_mem_iff hs ((s.orbit_ok _).2 hx) hbH _).trans (s.orbit_ok z)
  have hxb : g x = b := move_self a b
  let t : Stage H D E := {
    e := g
    left := insert x s.left
    right := insert b s.right
    closedL := isClosed_singleton.union s.closedL
    closedR := isClosed_singleton.union s.closedR
    paired := fun z ↦ by
      simp only [mem_insert_iff, ← hxb, EmbeddingLike.apply_eq_iff_eq]
      exact or_congr Iff.rfl ((pairedR _).trans (s.paired z))
    orbit_ok := hg
    color := fun z hz hh ↦ by
      rcases hz with rfl | hz
      · simpa only [hxb] using hcolor
      · change z ∈ D ↔ m (s.e z) ∈ E
        rw [fixedR ((s.paired _).2 hz)]
        exact s.color z hz hh }
  refine ⟨t, ⟨subset_insert _ _, subset_insert _ _, fun z hz ↦ fixedR ((s.paired _).2 hz),
    fun z hz ↦ congrArg s.e.symm (imR hz), ?_, ?_⟩, mem_insert _ _⟩
  · intro z i hi
    change (m (s.e z)).val i = (s.e z).val i
    by_cases hz : s.e z ∈ W
    · exact ((hk (moves_inside hm hz)).1.2 i hi).trans ((hk hz).1.2 i hi).symm
    · rw [show m (s.e z) = s.e z from hm hz]
  · intro z i hi
    change (s.e.symm (m.symm z)).val i = (s.e.symm z).val i
    by_cases hz : z ∈ W
    · exact ((hk (moves_inside him hz)).2 i hi).trans ((hk hz).2 i hi).symm
    · rw [show m.symm z = z from him hz]

private theorem freeze (s : Stage H D E) (n : ℕ) (K : Set Carrier)
    (hc : IsClosed K) (hd : Disjoint K H) :
    ∃ t : Stage H D E, Extends n s t ∧ K ⊆ t.left ∧ K ⊆ t.right := by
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
    fun _ _ ↦ rfl, fun _ _ _ ↦ rfl, fun _ _ _ ↦ rfl⟩,
    fun _ h ↦ Or.inl (Or.inr h), fun _ h ↦ Or.inr h⟩

private theorem advance (s : Stage H D E) (hs : Saturated H)
    (hD : Dense D) (hE : Dense E) (hdH : D ⊆ H) (heH : E ⊆ H)
    (hcD : Dense (H \ D)) (hcE : Dense (H \ E)) (x : Carrier) (hx : x ∈ H) (n : ℕ)
    (K : Set Carrier) (hc : IsClosed K) (hk : Disjoint K H) :
    ∃ t : Stage H D E, Extends n s t ∧ x ∈ t.left ∧ x ∈ t.right ∧ K ⊆ t.left ∧ K ⊆ t.right := by
  obtain ⟨u, hsu, hxu⟩ := move_step s hs heH hE hcE x hx n
  obtain ⟨v, huv, hxv⟩ := move_step u.flip hs hdH hD hcD x hx n
  obtain ⟨t, hvt, hkl, hkr⟩ := freeze v.flip n K hc hk
  exact ⟨t, (hsu.trans huv.flip).trans hvt, hvt.left (huv.right hxu), hvt.right hxv, hkl, hkr⟩

private theorem limit_map (e : ℕ → Carrier → Carrier) (K : ℕ → Set Carrier)
    (hcont : ∀ n, Continuous (e n)) (hm : Monotone K) (hc : ∀ x, ∃ n, x ∈ K n)
    (hfix : ∀ n, EqOn (e (n + 1)) (e n) (K n))
    (hcoord : ∀ n x i, i < n → (e (n + 1) x).val i = (e n x).val i) :
    ∃ f : Carrier → Carrier, Continuous f ∧ ∀ n, EqOn f (e n) (K n) := by
  choose k hk using hc
  let f (x : Carrier) := e (k x) x
  have stable {n m : ℕ} (hn : n ≤ m) {x : Carrier} (hx : x ∈ K n) : e m x = e n x := by
    induction m, hn using Nat.le_induction with
    | base => rfl
    | succ m h ih => exact (hfix m (hm h hx)).trans ih
  have fixed (n : ℕ) : EqOn f (e n) (K n) := by
    intro x hx
    exact (stable (le_max_left (k x) n) (hk x)).symm.trans (stable (le_max_right (k x) n) hx)
  have stableCoord (i : ℕ) {m : ℕ} (hm : i + 1 ≤ m) (x : Carrier) :
      (e m x).val i = (e (i + 1) x).val i := by
    induction m, hm using Nat.le_induction with
    | base => rfl
    | succ m h ih => exact (hcoord m x i (by omega)).trans ih
  refine ⟨f, continuous_induced_rng.2 (continuous_pi fun i ↦ ?_), fixed⟩
  have he (x : Carrier) : (f x).val i = (e (i + 1) x).val i := by
    let m := max (k x) (i + 1)
    rw [fixed m (hm (le_max_left _ _) (hk x))]
    exact stableCoord i (le_max_right _ _) x
  exact ((continuous_apply (A := fun _ : ℕ ↦ ℕ) i).comp
    (continuous_subtypeVal.comp (hcont (i + 1)))).congr (fun x ↦ (he x).symm)

/-- Two countable dense subsets of the constructed λ-set are carried onto one another. -/
theorem match_dense (hD : Dense D) (hcD : D.Countable) (hE : Dense E) (hcE : E.Countable) :
    ∃ h : Carrier ≃ₜ Carrier, h '' D = E := by
  classical
  have := uncountable_carrier
  obtain ⟨H, hcount, hs, hsub, hrem⟩ := exists_saturated (hcD.union hcE)
  have hdH : D ⊆ H := subset_union_left.trans hsub
  have heH : E ⊆ H := subset_union_right.trans hsub
  have h0 : Dense (H \ D) := hrem.mono (sdiff_subset_sdiff_right subset_union_left)
  have h1 : Dense (H \ E) := hrem.mono (sdiff_subset_sdiff_right subset_union_right)
  have := hcount.to_subtype
  have := (hD.nonempty.mono hdH).to_subtype
  obtain ⟨p, hp⟩ := exists_surjective_nat H
  obtain ⟨U, hU, hHU⟩ := (isGdelta_countable hcount).eq_iInter_nat
  let K (n : ℕ) := (U n)ᶜ
  have hdis (n : ℕ) : Disjoint (K n) H := by
    apply Set.disjoint_left.mpr
    intro x hx h
    exact hx (mem_iInter.1 (hHU ▸ h) n)
  let init : Stage H D E := {
    e := Homeomorph.refl _
    left := ∅
    right := ∅
    closedL := isClosed_empty
    closedR := isClosed_empty
    paired := fun _ ↦ Iff.rfl
    orbit_ok := fun _ ↦ Iff.rfl
    color := fun _ h ↦ h.elim }
  have step (n : ℕ) (s : Stage H D E) :=
    advance s hs hD hE hdH heH h0 h1 (p n).val (p n).property n (K n)
      (hU n).isClosed_compl (hdis n)
  let s : ℕ → Stage H D E := Nat.rec init fun n t ↦ (step n t).choose
  have hn (n : ℕ) := (step n (s n)).choose_spec
  have ext (n : ℕ) : Extends n (s n) (s (n + 1)) := (hn n).1
  have hmL := monotone_nat_of_le_succ (fun n ↦ (ext n).left)
  have hmR := monotone_nat_of_le_succ (fun n ↦ (ext n).right)
  have cover (x : Carrier) : ∃ n, x ∈ (s n).left ∧ x ∈ (s n).right := by
    by_cases h : x ∈ H
    · obtain ⟨n, he⟩ := hp ⟨x, h⟩
      have hx : (p n).val = x := congrArg Subtype.val he
      exact ⟨n + 1, hx ▸ (hn n).2.1, hx ▸ (hn n).2.2.1⟩
    · rw [hHU, mem_iInter] at h
      push Not at h
      obtain ⟨n, h⟩ := h
      exact ⟨n + 1, (hn n).2.2.2.1 h, (hn n).2.2.2.2 h⟩
  obtain ⟨f, hf, hfix⟩ := limit_map (fun n ↦ (s n).e) _ (fun n ↦ (s n).e.continuous)
    hmL (fun x ↦ (cover x).imp fun _ h ↦ h.1) (fun n ↦ (ext n).fixed) (fun n ↦ (ext n).close)
  obtain ⟨g, hg, hgfix⟩ := limit_map (fun n ↦ (s n).e.symm) _ (fun n ↦ (s n).e.symm.continuous)
    hmR (fun x ↦ (cover x).imp fun _ h ↦ h.2) (fun n ↦ (ext n).invFixed)
    (fun n ↦ (ext n).invClose)
  let h : Carrier ≃ₜ Carrier := {
    toFun := f
    invFun := g
    left_inv := fun x ↦ by
      obtain ⟨n, hx, _⟩ := cover x
      rw [hfix n hx, hgfix n ((s n).paired x |>.2 hx), Homeomorph.symm_apply_apply]
    right_inv := fun y ↦ by
      obtain ⟨n, _, hy⟩ := cover y
      have hx : (s n).e.symm y ∈ (s n).left := ((s n).paired _).1 (by simpa using hy)
      rw [hgfix n hy, hfix n hx, Homeomorph.apply_symm_apply]
    continuous_toFun := hf
    continuous_invFun := hg }
  refine ⟨h, h.image_eq_preimage_symm _ ▸ ?_⟩
  ext y
  obtain ⟨n, _, hy⟩ := cover y
  change g y ∈ D ↔ y ∈ E
  rw [hgfix n hy]
  by_cases hH : y ∈ H
  · have hp := (s n).color ((s n).e.symm y) (((s n).paired _).1 (by simpa using hy))
      (((s n).orbit_ok _).1 (by simpa using hH))
    simpa using hp
  · refine iff_of_false (fun hx ↦ hH ?_) (fun he ↦ hH (heH he))
    simpa using ((s n).orbit_ok _).2 (hdH hx)

end TopologyByExample.OpenProblems.Solutions.TbeOp1778
