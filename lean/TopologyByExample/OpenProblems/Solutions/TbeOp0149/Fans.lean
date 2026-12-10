/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0149.Space
public import Mathlib.Basic.Denumerable


/-!
# Local homeomorphisms of the double arrow space: fans and swaps

Throughout, `Y` is closed under tail equivalence. Replacing a prefix of the base of a point
(keeping its side) maps the part of the space over one cylinder homeomorphically onto the part
over another one. A *fan* is a basic neighbourhood `N p k`: the point `p` together with the
countably many cones indexed by `J p k`, which shrink to `p`. Matching the cones of two fans by
any bijection of their index sets, and the corners with each other, gives a homeomorphism
between the fans. Swapping two disjoint fans in this way is an involutive homeomorphism of the
whole space supported on the two fans; it carries one corner to the other and moves every other
point to a point whose base is tail equivalent to the original base.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology PiNat Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0149

variable {Y : Set Cantor}

/-! ### Prefix replacement on the space -/

/-- Replace a prefix of the base, keeping the side. -/
def R (m : ℕ) (t : Cantor) (n : ℕ) (q : Space Y) : Space Y := mk (repl m t n (base q)) (side q)

@[simp] theorem base_R (m : ℕ) (t : Cantor) (n : ℕ) (q : Space Y) :
    base (R m t n q) = repl m t n (base q) := rfl

theorem repl_mem_iff (hs : TailSaturated Y) (m : ℕ) (t : Cantor) (n : ℕ) (x : Cantor) :
    repl m t n x ∈ Y ↔ x ∈ Y :=
  ⟨fun h ↦ hs (tailEq_repl m t n x) h, fun h ↦ hs (tailEq_repl m t n x).symm h⟩

theorem side_R (hs : TailSaturated Y) {m : ℕ} {t : Cantor} {n : ℕ} {q : Space Y}
    (h : base q ∈ Y) : side (R m t n q) = side q :=
  side_mk _ ((repl_mem_iff hs m t n _).2 h)

theorem R_R (hs : TailSaturated Y) {s : Cantor} {m : ℕ} (t : Cantor) (n : ℕ) {q : Space Y}
    (hq : base q ∈ cylinder s m) : R n s m (R m t n q) = q := by
  refine ext_of (repl_repl t n hq) fun h ↦ ?_
  have hq' : base q ∈ Y := by
    have : base (R n s m (R m t n q)) = base q := repl_repl t n hq
    exact this ▸ h
  rw [coord_self_eq_side rfl, coord_self_eq_side (repl_repl t n hq),
    side_R hs (q := R m t n q) ((repl_mem_iff hs m t n _).2 hq'), side_R hs hq']

/-- Prefix replacement maps basic neighbourhoods inside the source cylinder to basic
neighbourhoods. -/
theorem R_mem_N (hs : TailSaturated Y) {s : Cantor} {m : ℕ} (t : Cantor) (n : ℕ)
    {q q' : Space Y} {k : ℕ} (hk : m ≤ k) (hq : base q ∈ cylinder s m)
    (hq' : q' ∈ N q k) : R m t n q' ∈ N (R m t n q) (k - m + n) := by
  refine ⟨repl_mem_cylinder_of t n hk hq'.1, fun h ↦ ?_⟩
  have hqY : base q ∈ Y := (repl_mem_iff hs m t n _).1 h
  have hq'c : base q' ∈ cylinder s m := fun i hi ↦ (hq'.1 i (hi.trans_le hk)).trans (hq i hi)
  have hN := hq'.2 hqY
  rw [coord_self_eq_side (p := R m t n q) (v := ⟨_, h⟩) rfl, side_R hs hqY]
  rw [coord_self_eq_side (p := q) (v := ⟨_, hqY⟩) rfl] at hN
  by_cases he : base q' = base q
  · have hq'Y : base q' ∈ Y := he ▸ hqY
    rw [coord_self_eq_side (show repl m t n (base q) = base (R m t n q') by
      change repl m t n (base q) = repl m t n (base q'); rw [he]), side_R hs hq'Y,
      ← coord_self_eq_side (v := ⟨base q, hqY⟩) he.symm]
    exact hN
  · have hne : repl m t n (base q) ≠ base (R m t n q') := by
      intro e
      exact he ((repl_injOn t n (s := s) hq hq'c e).symm)
    rw [coord_eq hne]
    change lexB (repl m t n (base q)) (repl m t n (base q')) = side q
    rw [lexB_congr (lexLt_repl t n hq hq'c), ← hN, coord_eq (Ne.symm he)]

/-- Prefix replacement is continuous at points over the source cylinder. -/
theorem continuousAt_R (hs : TailSaturated Y) {s : Cantor} {m : ℕ} (t : Cantor) (n : ℕ)
    {q : Space Y} (hq : base q ∈ cylinder s m) : ContinuousAt (R m t n) q := by
  refine continuousAt_of_N fun k ↦ ⟨k + m, fun q' hq' ↦ ?_⟩
  exact N_anti _ (by omega) (R_mem_N hs t n (by omega) hq hq')

theorem tailEq_base_R (m : ℕ) (t : Cantor) (n : ℕ) (q : Space Y) :
    TailEq (base (R m t n q)) (base q) := tailEq_repl m t n _

/-! ### Fan maps -/

open Classical in
/-- The fan map: corner to corner, and the cone of index `j` to the cone of index `e j`. -/
def fanMap (a b : Space Y) (k k' : ℕ) (e : J a k ≃ J b k') (q : Space Y) : Space Y :=
  if base q = base a then b else
    if hj : firstDiff (base q) (base a) ∈ J a k then
      R (firstDiff (base q) (base a) + 1) (flip (base b) (e ⟨_, hj⟩))
        ((e ⟨_, hj⟩ : ℕ) + 1) q
    else q

variable {a b : Space Y} {k k' : ℕ} {e : J a k ≃ J b k'}

theorem fanMap_corner : fanMap a b k k' e a = b := by simp [fanMap]

theorem fanMap_cone {q : Space Y} {j : ℕ} (hq : q ∈ coneSet a j) (hj : j ∈ J a k) :
    fanMap a b k k' e q = R (j + 1) (flip (base b) (e ⟨j, hj⟩)) ((e ⟨j, hj⟩ : ℕ) + 1) q := by
  have hne : base q ≠ base a := by
    intro h
    have h' : base q ∈ cone (base a) j := hq
    rw [h] at h'
    exact not_mem_cone_self _ _ h'
  have hd : firstDiff (base q) (base a) = j := firstDiff_of_mem_cone hq
  subst hd
  simp [fanMap, hne, hj]

theorem R_mem_coneSet (q : Space Y) (j : ℕ) (b : Space Y) (j' : ℕ) :
    R (j + 1) (flip (base b) j') (j' + 1) q ∈ coneSet b j' := by
  change repl (j + 1) (flip (base b) j') (j' + 1) (base q) ∈ cone (base b) j'
  rw [cone_eq_cylinder]
  exact repl_mem_cylinder _ _ _ _

theorem fanMap_mem_coneSet {q : Space Y} {j : ℕ} (hq : q ∈ coneSet a j) (hj : j ∈ J a k) :
    fanMap a b k k' e q ∈ coneSet b (e ⟨j, hj⟩) := by
  rw [fanMap_cone hq hj]
  exact R_mem_coneSet q j b _

theorem fanMap_mem_N {q : Space Y} (hq : q ∈ N a k) : fanMap a b k k' e q ∈ N b k' := by
  rcases mem_N_iff.1 hq with rfl | ⟨j, hj, hqj⟩
  · rw [fanMap_corner]
    exact mem_N_self _ _
  · exact coneSet_subset_N (e ⟨j, hj⟩).property (fanMap_mem_coneSet hqj hj)

theorem fanMap_symm_fanMap (hs : TailSaturated Y) {q : Space Y} (hq : q ∈ N a k) :
    fanMap b a k' k e.symm (fanMap a b k k' e q) = q := by
  rcases mem_N_iff.1 hq with rfl | ⟨j, hj, hqj⟩
  · rw [fanMap_corner, fanMap_corner]
  · have h1 := fanMap_mem_coneSet (e := e) hqj hj
    rw [fanMap_cone h1 (e ⟨j, hj⟩).property]
    simp only [Subtype.coe_eta, Equiv.symm_apply_apply]
    rw [fanMap_cone hqj hj]
    have hc : base q ∈ cylinder (flip (base a) j) (j + 1) := by
      rw [← cone_eq_cylinder]
      exact hqj
    exact R_R hs _ _ hc

theorem tailEq_fanMap {q : Space Y} (hq : q ∈ N a k) (hqa : q ≠ a) :
    TailEq (base (fanMap a b k k' e q)) (base q) := by
  rcases mem_N_iff.1 hq with rfl | ⟨j, hj, hqj⟩
  · exact absurd rfl hqa
  · rw [fanMap_cone hqj hj]
    exact tailEq_base_R _ _ _ _

theorem J_mono {p : Space Y} {k₁ k₂ : ℕ} (h : k₁ ≤ k₂) : J p k₂ ⊆ J p k₁ :=
  fun _ hj ↦ ⟨h.trans hj.1, hj.2⟩

theorem continuousAt_fanMap (hs : TailSaturated Y) {q : Space Y} (hq : q ∈ N a k) :
    ContinuousAt (fanMap a b k k' e) q := by
  rcases mem_N_iff.1 hq with hqa | ⟨j, hj, hqj⟩
  · rw [hqa]
    refine continuousAt_of_N fun n ↦ ?_
    have hfin : {i : J a k | ((e i : ℕ)) < n}.Finite :=
      (Set.finite_Iio n).preimage
        ((Subtype.val_injective.comp e.injective).injOn)
    obtain ⟨K, hK⟩ := (hfin.image Subtype.val).bddAbove
    refine ⟨max k (K + 1), fun r hr ↦ ?_⟩
    rw [fanMap_corner]
    rcases mem_N_iff.1 hr with rfl | ⟨i, hi, hri⟩
    · rw [fanMap_corner]
      exact mem_N_self _ _
    · have hik : i ∈ J a k := J_mono (le_max_left _ _) hi
      have hin : n ≤ (e ⟨i, hik⟩ : ℕ) := by
        by_contra! hlt
        have := hK (mem_image_of_mem _ (show ⟨i, hik⟩ ∈ {i : J a k | ((e i : ℕ)) < n} from hlt))
        have := hi.1
        simp only at *
        omega
      refine coneSet_subset_N ⟨hin, (e ⟨i, hik⟩).property.2⟩ (fanMap_mem_coneSet hri hik)
  · have hc : base q ∈ cylinder (flip (base a) j) (j + 1) := by
      rw [← cone_eq_cylinder]
      exact hqj
    have hev : fanMap a b k k' e =ᶠ[𝓝 q]
        R (j + 1) (flip (base b) (e ⟨j, hj⟩)) ((e ⟨j, hj⟩ : ℕ) + 1) := by
      filter_upwards [(isOpen_coneSet a j).mem_nhds hqj] with r hr
      exact fanMap_cone hr hj
    exact (continuousAt_R hs _ _ hc).congr_of_eventuallyEq hev

/-! ### Swaps of two disjoint fans -/

open Classical in
/-- Exchange two disjoint fans by fan maps; the identity elsewhere. -/
def swapFun (a b : Space Y) (k k' : ℕ) (e : J a k ≃ J b k') (q : Space Y) : Space Y :=
  if q ∈ N a k then fanMap a b k k' e q else
    if q ∈ N b k' then fanMap b a k' k e.symm q else q

theorem swapFun_involutive (hs : TailSaturated Y) (hd : Disjoint (N a k) (N b k')) :
    Function.Involutive (swapFun a b k k' e) := by
  intro q
  by_cases h1 : q ∈ N a k
  · have h2 : fanMap a b k k' e q ∈ N b k' := fanMap_mem_N h1
    have h3 : fanMap a b k k' e q ∉ N a k := fun h ↦ disjoint_left.1 hd h h2
    simp only [swapFun, h1, h2, h3, ite_true, ite_false]
    exact fanMap_symm_fanMap hs h1
  · by_cases h2 : q ∈ N b k'
    · have h4 : fanMap b a k' k e.symm q ∈ N a k := fanMap_mem_N h2
      simp only [swapFun, h1, h2, h4, ite_true, ite_false]
      have := fanMap_symm_fanMap (e := e.symm) hs h2
      simpa using this
    · simp [swapFun, h1, h2]

theorem continuous_swapFun (hs : TailSaturated Y) :
    Continuous (swapFun a b k k' e) := by
  refine continuous_iff_continuousAt.2 fun q ↦ ?_
  by_cases h1 : q ∈ N a k
  · have hev : swapFun a b k k' e =ᶠ[𝓝 q] fanMap a b k k' e := by
      filter_upwards [(isOpen_N a k).mem_nhds h1] with r hr
      simp [swapFun, hr]
    exact (continuousAt_fanMap hs h1).congr_of_eventuallyEq hev
  · by_cases h2 : q ∈ N b k'
    · have hev : swapFun a b k k' e =ᶠ[𝓝 q] fanMap b a k' k e.symm := by
        filter_upwards [(isOpen_N b k').mem_nhds h2, (isClosed_N a k).isOpen_compl.mem_nhds h1]
          with r hr hr'
        simp [swapFun, hr, show r ∉ N a k from hr']
      exact (continuousAt_fanMap hs h2).congr_of_eventuallyEq hev
    · have hev : swapFun a b k k' e =ᶠ[𝓝 q] id := by
        filter_upwards [(isClosed_N a k).isOpen_compl.mem_nhds h1,
          (isClosed_N b k').isOpen_compl.mem_nhds h2] with r hr hr'
        simp [swapFun, show r ∉ N a k from hr, show r ∉ N b k' from hr']
      exact continuousAt_id.congr_of_eventuallyEq hev

/-- The swap of two disjoint fans as a homeomorphism. -/
def swap (hs : TailSaturated Y) (a b : Space Y) (k k' : ℕ) (e : J a k ≃ J b k')
    (hd : Disjoint (N a k) (N b k')) : Space Y ≃ₜ Space Y where
  toFun := swapFun a b k k' e
  invFun := swapFun a b k k' e
  left_inv := swapFun_involutive hs hd
  right_inv := swapFun_involutive hs hd
  continuous_toFun := continuous_swapFun hs
  continuous_invFun := continuous_swapFun hs

theorem swap_corner (hs : TailSaturated Y) (hd : Disjoint (N a k) (N b k')) :
    swap hs a b k k' e hd a = b := by
  change swapFun a b k k' e a = b
  simp [swapFun, mem_N_self, fanMap_corner]

theorem swap_eq_self (hs : TailSaturated Y) (hd : Disjoint (N a k) (N b k')) {q : Space Y}
    (h1 : q ∉ N a k) (h2 : q ∉ N b k') : swap hs a b k k' e hd q = q := by
  change swapFun a b k k' e q = q
  simp [swapFun, h1, h2]

theorem swap_mem (hs : TailSaturated Y) (hd : Disjoint (N a k) (N b k')) {q : Space Y}
    (h : q ∈ N a k ∪ N b k') : swap hs a b k k' e hd q ∈ N a k ∪ N b k' := by
  change swapFun a b k k' e q ∈ _
  rcases h with h | h
  · simp only [swapFun, h, ite_true]
    exact Or.inr (fanMap_mem_N h)
  · have h1 : q ∉ N a k := fun h' ↦ disjoint_left.1 hd h' h
    simp only [swapFun, h1, h, ite_true, ite_false]
    exact Or.inl (fanMap_mem_N h)

/-- Away from the two corners, the swap moves bases within their tail-equivalence class. -/
theorem tailEq_swap (hs : TailSaturated Y) (hd : Disjoint (N a k) (N b k')) {q : Space Y}
    (ha : q ≠ a) (hb : q ≠ b) : TailEq (base (swap hs a b k k' e hd q)) (base q) := by
  change TailEq (base (swapFun a b k k' e q)) (base q)
  by_cases h1 : q ∈ N a k
  · simp only [swapFun, h1, ite_true]
    exact tailEq_fanMap h1 ha
  · by_cases h2 : q ∈ N b k'
    · simp only [swapFun, h1, h2, ite_true, ite_false]
      exact tailEq_fanMap h2 hb
    · simp only [swapFun, h1, h2, ite_false]
      exact TailEq.refl _

/-- Any two fans can be matched: their index sets are countably infinite. -/
theorem nonempty_equiv_J (hY : NoEventuallyConst Y) (a b : Space Y) (k k' : ℕ) :
    Nonempty (J a k ≃ J b k') := by
  have := (J_infinite hY a k).to_subtype
  have := (J_infinite hY b k').to_subtype
  obtain ⟨da⟩ := nonempty_denumerable (J a k)
  obtain ⟨db⟩ := nonempty_denumerable (J b k')
  exact ⟨da.eqv.trans db.eqv.symm⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0149
