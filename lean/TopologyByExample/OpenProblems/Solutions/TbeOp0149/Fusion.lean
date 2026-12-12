/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0149.Fans

/-!
# Matching two countable dense subsets of the double arrow space

Let `Y` be closed under tail equivalence, with no eventually constant member, and with the
following covering property: for every countable `C`, the points of `Y` outside `C` are covered by
countably many closed sets disjoint from `C`. Then any two countable dense subsets of `Space Y`
are carried onto one another by a homeomorphism.

The homeomorphism is built by a back-and-forth argument. At each finite stage we have a
homeomorphism together with closed sets on both sides that later stages leave unchanged. The
next change is a swap of two small fans inside a basic neighbourhood that avoids the frozen sets.
The homeomorphisms converge coordinatewise: a digit of the base settles once the windows become
small, and the coordinate at `v ∈ Y` settles once some point over `v` is frozen. The coordinate
limits of the homeomorphisms and of their inverses are continuous and inverse to each other.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace PiNat

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0149

variable {Y : Set Cantor}

/-! ### Coordinatewise limits -/

/-- Homeomorphisms whose coordinates settle have a continuous coordinatewise limit. -/
theorem exists_limit (e : ℕ → Space Y → Space Y) (hc : ∀ n, Continuous (e n))
    (N : Coord Y → ℕ) (hst : ∀ c m z, N c ≤ m → (e m z).val c = (e (N c) z).val c) :
    ∃ F : Space Y → Space Y, Continuous F ∧ (∀ z c, (F z).val c = (e (N c) z).val c) ∧
      ∀ z, Tendsto (fun m ↦ e m z) atTop (𝓝 (F z)) := by
  let F0 (z : Space Y) : Coord Y → Bool := fun c ↦ (e (N c) z).val c
  have ht (z : Space Y) : Tendsto (fun m ↦ (e m z).val) atTop (𝓝 (F0 z)) :=
    tendsto_pi_nhds.2 fun c ↦ tendsto_atTop_of_eventually_const (i₀ := N c)
      fun m hm ↦ hst c m z hm
  have hmem (z : Space Y) : IsPt Y (F0 z) :=
    (isClosed_isPt Y).mem_of_tendsto (ht z) (Eventually.of_forall fun m ↦ (e m z).property)
  refine ⟨fun z ↦ ⟨F0 z, hmem z⟩, ?_, fun _ _ ↦ rfl, fun z ↦ tendsto_subtype_rng.2 (ht z)⟩
  exact Continuous.subtype_mk (continuous_pi fun c ↦
    (continuous_apply (A := fun _ : Coord Y ↦ Bool) c).comp
      (continuous_subtypeVal.comp (hc (N c)))) _

/-- The coordinatewise limits of homeomorphisms and of their inverses are inverse. -/
theorem limit_left_inv (e : ℕ → Space Y ≃ₜ Space Y) (N : Coord Y → ℕ)
    (hst : ∀ c m z, N c ≤ m → (e m z).val c = (e (N c) z).val c)
    {F G : Space Y → Space Y} (hF : ∀ z c, (F z).val c = (e (N c) z).val c)
    (hG : ∀ z, Tendsto (fun m ↦ (e m).symm z) atTop (𝓝 (G z))) (y : Space Y) :
    F (G y) = y := by
  apply Subtype.ext
  funext c
  rw [hF]
  let O := {z : Space Y | (e (N c) z).val c = (e (N c) (G y)).val c}
  have hO : IsOpen O := (isOpen_discrete {(e (N c) (G y)).val c}).preimage
    ((continuous_apply (A := fun _ : Coord Y ↦ Bool) c).comp
      (continuous_subtypeVal.comp (e (N c)).continuous))
  obtain ⟨m, hm1, hm2⟩ := ((hG y).eventually (hO.mem_nhds rfl)).and
    (eventually_ge_atTop (N c)) |>.exists
  have h1 : (e (N c) (G y)).val c = (e (N c) ((e m).symm y)).val c := hm1.symm
  rw [h1, ← hst c m _ hm2, Homeomorph.apply_symm_apply]

/-! ### Stages -/

/-- A finite stage of the back-and-forth construction. -/
structure Stage (H D E : Set (Space Y)) where
  /-- The current homeomorphism. -/
  e : Space Y ≃ₜ Space Y
  /-- The frozen part of the domain. -/
  left : Set (Space Y)
  /-- The frozen part of the range. -/
  right : Set (Space Y)
  closedL : IsClosed left
  closedR : IsClosed right
  paired (x) : e x ∈ right ↔ x ∈ left
  orbit_ok (x) : e x ∈ H ↔ x ∈ H
  color (x) : x ∈ left → x ∈ H → (x ∈ D ↔ e x ∈ E)

/-- A later stage, close to the earlier one up to precision `n`. -/
structure Extends {H D E : Set (Space Y)} (n : ℕ) (s t : Stage H D E) : Prop where
  left : s.left ⊆ t.left
  right : s.right ⊆ t.right
  fixed : EqOn t.e s.e s.left
  invFixed : EqOn t.e.symm s.e.symm s.right
  close (x : Space Y) (i : ℕ) : i < n → base (t.e x) i = base (s.e x) i
  invClose (x : Space Y) (i : ℕ) : i < n → base (t.e.symm x) i = base (s.e.symm x) i
  coordFix (v : Y) : (∃ r ∈ s.right, base r = v.val) → ∀ x, coord (t.e x) v = coord (s.e x) v
  invCoordFix (v : Y) : (∃ r ∈ s.left, base r = v.val) →
    ∀ x, coord (t.e.symm x) v = coord (s.e.symm x) v

variable {H D E : Set (Space Y)}

theorem Extends.refl (n : ℕ) (s : Stage H D E) : Extends n s s :=
  ⟨Subset.rfl, Subset.rfl, fun _ _ ↦ rfl, fun _ _ ↦ rfl, fun _ _ _ ↦ rfl, fun _ _ _ ↦ rfl,
    fun _ _ _ ↦ rfl, fun _ _ _ ↦ rfl⟩

theorem Extends.trans {n : ℕ} {s t u : Stage H D E}
    (a : Extends n s t) (b : Extends n t u) : Extends n s u where
  left := a.left.trans b.left
  right := a.right.trans b.right
  fixed _ hx := (b.fixed (a.left hx)).trans (a.fixed hx)
  invFixed _ hx := (b.invFixed (a.right hx)).trans (a.invFixed hx)
  close x i hi := (b.close x i hi).trans (a.close x i hi)
  invClose x i hi := (b.invClose x i hi).trans (a.invClose x i hi)
  coordFix v hv x := by
    obtain ⟨r, hr, hb⟩ := hv
    exact (b.coordFix v ⟨r, a.right hr, hb⟩ x).trans (a.coordFix v ⟨r, hr, hb⟩ x)
  invCoordFix v hv x := by
    obtain ⟨r, hr, hb⟩ := hv
    exact (b.invCoordFix v ⟨r, a.left hr, hb⟩ x).trans (a.invCoordFix v ⟨r, hr, hb⟩ x)

/-- Exchanging the roles of domain and range. -/
def Stage.flip (s : Stage H D E) : Stage H E D where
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

theorem Extends.flip {n : ℕ} {s t : Stage H D E} (a : Extends n s t) :
    Extends n s.flip t.flip :=
  ⟨a.right, a.left, a.invFixed, a.fixed, a.invClose, a.close, a.invCoordFix, a.coordFix⟩

theorem moves_inside {f : Space Y ≃ₜ Space Y} {W : Set (Space Y)}
    (hf : EqOn f id Wᶜ) {x : Space Y} (hx : x ∈ W) : f x ∈ W := by
  by_contra hn
  have he : f (f x) = f x := hf hn
  exact hn ((f.injective he).symm ▸ hx)

/-- Sets of points closed under tail equivalence of bases. -/
def BaseSat (H : Set (Space Y)) : Prop :=
  ∀ ⦃q r : Space Y⦄, TailEq (base q) (base r) → q ∈ H → r ∈ H

theorem nonempty_N_diff (hY : NoEventuallyConst Y) (a : Space Y) (k : ℕ) :
    (N a k \ {a}).Nonempty := by
  obtain ⟨j, hj⟩ := (J_infinite hY a k).nonempty
  refine ⟨mk (flip (base a) j) true, coneSet_subset_N hj ?_, fun h ↦ ?_⟩
  · change flip (base a) j ∈ cone (base a) j
    rw [cone_eq_cylinder]
    exact self_mem_cylinder _ _
  · have : flip (base a) j j = base a j := by
      have := congrArg base h
      simp only [base_mk] at this
      rw [this]
    simp [flip] at this

/-- A swap of two small fans inside a basic neighbourhood. -/
theorem exists_swap (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hH : BaseSat H)
    {a b : Space Y} {k : ℕ} (hb : b ∈ N a k) (hba : b ≠ a) (haH : a ∈ H) (hbH : b ∈ H) :
    ∃ m : Space Y ≃ₜ Space Y, m a = b ∧ EqOn m id (N a k)ᶜ ∧ (∀ q, m q ∈ H ↔ q ∈ H) := by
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
  refine ⟨m, hma, hsupp, fun q ↦ ?_⟩
  by_cases h1 : q = a
  · subst h1
    rw [hma]
    exact iff_of_true hbH haH
  · by_cases h2 : q = b
    · subst h2
      rw [hmb]
      exact iff_of_true haH hbH
    · have ht := tailEq_swap (e := eq) hs hd h1 h2
      exact ⟨fun h ↦ hH ht h, fun h ↦ hH ht.symm h⟩

/-- Every point of `H` can be added to the frozen part of the domain. -/
theorem move_step (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hH : BaseSat H)
    (s : Stage H D E) (hEH : E ⊆ H) (hE : Dense E) (hcE : Dense (H \ E))
    (x : Space Y) (hx : x ∈ H) (n : ℕ) :
    ∃ t : Stage H D E, Extends n s t ∧ x ∈ t.left := by
  classical
  by_cases hp : x ∈ s.left
  · exact ⟨s, .refl n s, hp⟩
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
  obtain ⟨m, hxb, hm, hmH⟩ := exists_swap hs hY hH hbW hba haH hbH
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
    fun z hz ↦ congrArg s.e.symm (imR hz), ?_, ?_, ?_, ?_⟩, mem_insert _ _⟩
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

/-- Freezing a closed set disjoint from `H` on both sides. -/
theorem freeze (s : Stage H D E) (n : ℕ) (K : Set (Space Y))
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
    fun _ _ ↦ rfl, fun _ _ _ ↦ rfl, fun _ _ _ ↦ rfl, fun _ _ _ ↦ rfl, fun _ _ _ ↦ rfl⟩,
    fun _ h ↦ Or.inl (Or.inr h), fun _ h ↦ Or.inr h⟩

theorem advance (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hH : BaseSat H)
    (s : Stage H D E) (hD : Dense D) (hE : Dense E) (hdH : D ⊆ H) (heH : E ⊆ H)
    (hcD : Dense (H \ D)) (hcE : Dense (H \ E)) (x : Space Y) (hx : x ∈ H) (n : ℕ)
    (K : Set (Space Y)) (hc : IsClosed K) (hk : Disjoint K H) :
    ∃ t : Stage H D E, Extends n s t ∧ x ∈ t.left ∧ x ∈ t.right ∧ K ⊆ t.left ∧ K ⊆ t.right := by
  obtain ⟨u, hsu, hxu⟩ := move_step hs hY hH s heH hE hcE x hx n
  obtain ⟨v, huv, hxv⟩ := move_step hs hY hH u.flip hdH hD hcD x hx n
  obtain ⟨t, hvt, hkl, hkr⟩ := freeze v.flip n K hc hk
  exact ⟨t, (hsu.trans huv.flip).trans hvt, hvt.left (huv.right hxu), hvt.right hxv, hkl, hkr⟩

/-! ### The matching theorem -/

/-- The covering property of `λ′`-sets. -/
def LambdaPrime (Y : Set Cantor) : Prop :=
  ∀ C : Set Cantor, C.Countable → ∃ K : ℕ → Set Cantor, (∀ j, IsClosed (K j)) ∧
    (∀ j, Disjoint (K j) C) ∧ ∀ y ∈ Y, y ∉ C → ∃ j, y ∈ K j

theorem exists_not_mem_of_countable {s : Set Cantor} (h : s.Countable) : ∃ x, x ∉ s := by
  rcases s.eq_empty_or_nonempty with rfl | hne
  · exact ⟨fun _ ↦ false, fun h ↦ h⟩
  obtain ⟨f, hf⟩ := h.exists_eq_range hne
  refine ⟨fun n ↦ !(f n n), ?_⟩
  rw [hf]
  rintro ⟨n, hn⟩
  have := congrFun hn n
  simp at this

theorem tailClass_meets_cone (x₀ x : Cantor) (j : ℕ) :
    ({y | TailEq y x₀} ∩ cone x j).Nonempty := by
  refine ⟨repl 0 (flip x j) (j + 1) x₀, tailEq_repl _ _ _ _, ?_⟩
  rw [cone_eq_cylinder]
  exact repl_mem_cylinder _ _ _ _

theorem stable_of_succ {α : Type*} (f : ℕ → α) {n : ℕ} (P : ℕ → Prop)
    (hP : ∀ m, n ≤ m → P m → P (m + 1)) (h0 : P n) (hstep : ∀ m, P m → f (m + 1) = f m)
    {m : ℕ} (hm : n ≤ m) : f m = f n ∧ P m := by
  induction m, hm using Nat.le_induction with
  | base => exact ⟨rfl, h0⟩
  | succ m h ih => exact ⟨(hstep m ih.2).trans ih.1, hP m h ih.2⟩

/-- Two countable dense subsets are carried onto one another by a homeomorphism. -/
theorem match_dense (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hL : LambdaPrime Y)
    (hD : Dense D) (hcD : D.Countable) (hE : Dense E) (hcE : E.Countable) :
    ∃ h : Space Y ≃ₜ Space Y, h '' D = E := by
  classical
  have : Nonempty (Space Y) := ⟨mk (fun _ ↦ false) true⟩
  -- the countable saturated set of bases
  set B := base '' (D ∪ E)
  have hB : B.Countable := (hcD.union hcE).image _
  set S := {y | ∃ x ∈ B, TailEq y x}
  have hS : S.Countable := by
    have : S = ⋃ x ∈ B, {y | TailEq y x} := by ext; simp [S]
    rw [this]
    exact hB.biUnion fun x _ ↦ countable_tailClass x
  obtain ⟨x₀, hx₀⟩ := exists_not_mem_of_countable hS
  set G := S ∪ {y | TailEq y x₀}
  have hG : G.Countable := hS.union (countable_tailClass x₀)
  set H := base ⁻¹' G with hHdef
  have hH : BaseSat H := by
    intro q r hqr hq
    rcases hq with ⟨x, hx, hqx⟩ | hq
    · exact Or.inl ⟨x, hx, hqr.symm.trans hqx⟩
    · exact Or.inr (hqr.symm.trans hq)
  have hdH : D ⊆ H := fun q hq ↦ Or.inl ⟨base q, ⟨q, Or.inl hq, rfl⟩, TailEq.refl _⟩
  have heH : E ⊆ H := fun q hq ↦ Or.inl ⟨base q, ⟨q, Or.inr hq, rfl⟩, TailEq.refl _⟩
  have hdense := dense_image_mk (Y := Y) hY (tailClass_meets_cone x₀) true
  have hnot : ∀ y, TailEq y x₀ → mk (Y := Y) y true ∉ D ∪ E := by
    intro y hy h
    exact hx₀ ⟨y, ⟨_, h, rfl⟩, hy.symm⟩
  have h0 : Dense (H \ D) := hdense.mono (by
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨Or.inr hy, fun h ↦ hnot y hy (Or.inl h)⟩)
  have h1 : Dense (H \ E) := hdense.mono (by
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨Or.inr hy, fun h ↦ hnot y hy (Or.inr h)⟩)
  have hHc : H.Countable := by
    refine ((hG.prod (countable_univ (α := Bool))).image
      fun p : Cantor × Bool ↦ mk (Y := Y) p.1 p.2).mono fun q hq ↦ ?_
    exact ⟨(base q, side q), ⟨hq, trivial⟩, mk_base_side q⟩
  have := hHc.to_subtype
  have := (hD.nonempty.mono hdH).to_subtype
  obtain ⟨p, hp⟩ := exists_surjective_nat H
  obtain ⟨K, hKc, hKd, hKY⟩ := hL G hG
  let KX (j : ℕ) : Set (Space Y) := base ⁻¹' K j
  have hKXc (j : ℕ) : IsClosed (KX j) := (hKc j).preimage continuous_base
  have hdis (j : ℕ) : Disjoint (KX j) H :=
    disjoint_left.2 fun q h1 h2 ↦ disjoint_left.1 (hKd j) h1 h2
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
    advance hs hY hH s hD hE hdH heH h0 h1 (p n).val (p n).property n (KX n) (hKXc n) (hdis n)
  let s : ℕ → Stage H D E := Nat.rec init fun n t ↦ (step n t).choose
  have hn (n : ℕ) := (step n (s n)).choose_spec
  have ext (n : ℕ) : Extends n (s n) (s (n + 1)) := (hn n).1
  have hmL := monotone_nat_of_le_succ (fun n ↦ (ext n).left)
  have hmR := monotone_nat_of_le_succ (fun n ↦ (ext n).right)
  have coverH (x : Space Y) (hx : x ∈ H) : ∃ n, x ∈ (s n).left ∧ x ∈ (s n).right := by
    obtain ⟨n, he⟩ := hp ⟨x, hx⟩
    have hx : (p n).val = x := congrArg Subtype.val he
    exact ⟨n + 1, hx ▸ (hn n).2.1, hx ▸ (hn n).2.2.1⟩
  have coverY (v : Y) : ∃ n, ∃ r, base r = v.val ∧ r ∈ (s n).left ∧ r ∈ (s n).right := by
    by_cases hv : v.val ∈ G
    · obtain ⟨n, h⟩ := coverH (mk v.val true) hv
      exact ⟨n, _, rfl, h⟩
    · obtain ⟨j, hj⟩ := hKY v.val v.property hv
      exact ⟨j + 1, mk v.val true, rfl, (hn j).2.2.2.1 hj, (hn j).2.2.2.2 hj⟩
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
  -- on frozen sets the limits agree with the stages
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
  refine ⟨h, ?_⟩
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

end TopologyByExample.OpenProblems.Solutions.TbeOp0149
