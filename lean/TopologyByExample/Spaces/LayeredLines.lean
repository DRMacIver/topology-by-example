/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Spaces.SparseTwin055
public import TopologyByExample.Theorems.CantorCopies
import all TopologyByExample.Spaces.SparseTwin055

/-!
# A uniquely homogeneous space containing a copy of the real line

We use Evgenii Pavlov's real layered order. Moving the bottom of each upper cone
up one level allows each level to carry its ordinary real topology. The original
order can still be recovered from inclusion of the strict specialization cones.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace
namespace TopologyByExample.Spaces.LayeredLines

open RealLayeredSpace

/-- A copy of the layered set with a different topology. -/
structure Point where
  /-- The corresponding point of the real layered order. -/
  val : X

/-- Place the bottom of the cone one level above the given point. -/
def up (x : Point) : X := ⟨x.val.n + 1, x.val.r⟩

private theorem up_le_iff {x y : Point} : up x ≤ up y ↔ x.val ≤ y.val := by
  change (_ ∧ _ ∨ _ ∧ _) ↔ (_ ∧ _ ∨ _ ∧ _)
  simp only [up, add_left_inj, add_lt_add_iff_right, add_sub_add_right_eq_sub]

private theorem up_higher (x : Point) : x.val ≤ up x := by
  refine Or.inr ⟨by simp [up], ?_⟩
  simp [up, cost]

private theorem level_lt {x y : Point} (h : up x ≤ y.val) : x.val.n < y.val.n := by
  rcases h with ⟨h, -⟩ | ⟨h, -⟩ <;> dsimp [up] at h <;> omega

/-- Parameterise a horizontal line by its ordinary real coordinate. -/
def row (n : ℤ) (r : ℝ) : Point := ⟨⟨n, r⟩⟩

instance : TopologicalSpace Point where
  IsOpen s := (∀ n, IsOpen (row n ⁻¹' s)) ∧
    ∀ x ∈ s, ∀ y, up x ≤ y.val → y ∈ s
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ _ _ ↦ trivial⟩
  isOpen_inter _ _ ha hb := ⟨fun n ↦ (ha.1 n).inter (hb.1 n), fun x hx y hy ↦
    ⟨ha.2 x hx.1 y hy, hb.2 x hx.2 y hy⟩⟩
  isOpen_sUnion S hS := by
    constructor
    · intro n
      rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).1 n
    rintro x hx y hy
    obtain ⟨s, hs, h⟩ := mem_sUnion.mp hx
    exact mem_sUnion.mpr ⟨s, hs, (hS s hs).2 x h y hy⟩

private theorem isOpen_iff {s : Set Point} :
    IsOpen s ↔ (∀ n, IsOpen (row n ⁻¹' s)) ∧ ∀ x ∈ s, ∀ y, up x ≤ y.val → y ∈ s :=
  Iff.rfl

private theorem lower_open (y : Point) :
    IsOpen {x | x ≠ y ∧ ¬ up x ≤ y.val} := by
  rw [isOpen_iff]
  constructor
  · intro n
    have hne : IsOpen {r | row n r ≠ y} := by
      by_cases e : n = y.val.n
      · have he : {r | row n r ≠ y} = ({y.val.r} : Set ℝ)ᶜ := by
          subst n
          cases y with
          | mk a =>
            cases a
            ext
            simp [row]
        rw [he]
        exact isClosed_singleton.isOpen_compl
      have he : {r | row n r ≠ y} = (univ : Set ℝ) :=
        eq_univ_of_forall fun _ h ↦ e (congrArg (fun a ↦ a.val.n) h)
      rw [he]
      exact isOpen_univ
    refine hne.inter (show IsOpen {r | ¬ up (row n r) ≤ y.val} from ?_)
    have hclose : IsClosed {r | up (row n r) ≤ y.val} := by
      change IsClosed ({_r : ℝ | n + 1 = y.val.n} ∩ {r | r ≤ y.val.r} ∪
        {_r : ℝ | n + 1 < y.val.n} ∩
          {r | r + cost (y.val.n - (n + 1)) ≤ y.val.r})
      exact (isClosed_const.inter isClosed_Iic).union
        (isClosed_const.inter (isClosed_le (continuous_id.add continuous_const) continuous_const))
    exact hclose.isOpen_compl
  rintro x ⟨_, hx⟩ z hz
  exact ⟨fun h ↦ hx (h ▸ hz), fun h ↦ hx (hz.trans ((up_higher z).trans h))⟩

/-- A distinct point specializes to another exactly when it lies
in the latter's raised cone. -/
theorem strict_specializes {x y : Point} : (y ⤳ x ∧ y ≠ x) ↔ up x ≤ y.val := by
  constructor
  · rintro ⟨hs, hn⟩
    by_contra h
    exact (specializes_iff_forall_open.mp hs _ (lower_open y) ⟨Ne.symm hn, h⟩).1 rfl
  intro h
  refine ⟨specializes_iff_forall_open.mpr fun _ ho hx ↦
    (isOpen_iff.mp ho).2 x hx y h, ?_⟩
  rintro rfl
  exact lt_irrefl _ (level_lt h)

private theorem preserves_cone (e : Point ≃ₜ Point) {x y : Point}
    (h : up x ≤ y.val) : up (e x) ≤ (e y).val := by
  obtain ⟨hs, hn⟩ := strict_specializes.mpr h
  exact strict_specializes.mp ⟨hs.map e.continuous, e.injective.ne hn⟩

/-- The strict cone of a point is the principal upper set of its raised point.
Comparing two such cones recovers the original order. -/
theorem preserves_order (e : Point ≃ₜ Point) {x y : Point} (h : x.val ≤ y.val) :
    (e x).val ≤ (e y).val := by
  let z : Point := ⟨up (e y)⟩
  have hzy : up (e y) ≤ z.val := le_rfl
  have hyz : up y ≤ (e.symm z).val := by
    simpa only [Homeomorph.symm_apply_apply] using preserves_cone e.symm hzy
  have hzx := preserves_cone e ((up_le_iff.mpr h).trans hyz)
  rw [Homeomorph.apply_symm_apply] at hzx
  exact up_le_iff.mp hzx

private theorem inherited_continuous (e : Point ≃ₜ Point) :
    Continuous (fun a : X ↦ (e ⟨a⟩).val) := by
  refine continuous_def.mpr fun s hs ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr ?_
  exact (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hs).preimage
    (fun a b hab ↦ preserves_order e (x := ⟨a⟩) (y := ⟨b⟩) hab)

private def inherited (e : Point ≃ₜ Point) : X ≃ₜ X where
  toFun a := (e ⟨a⟩).val
  invFun a := (e.symm ⟨a⟩).val
  left_inv a := congrArg Point.val (e.symm_apply_apply ⟨a⟩)
  right_inv a := congrArg Point.val (e.apply_symm_apply ⟨a⟩)
  continuous_toFun := inherited_continuous e
  continuous_invFun := inherited_continuous e.symm

private def translate (n : ℤ) (s : ℝ) (x : Point) : Point :=
  row (x.val.n + n) (x.val.r + s)

private theorem translate_continuous (n : ℤ) (s : ℝ) : Continuous (translate n s) := by
  refine continuous_def.mpr fun U ho ↦ isOpen_iff.mpr ⟨fun i ↦ ?_, fun x hx y h ↦ ?_⟩
  · exact ((isOpen_iff.mp ho).1 (i + n)).preimage (continuous_id.add continuous_const)
  refine (isOpen_iff.mp ho).2 _ hx _ ?_
  have he : up (translate n s x) = shiftF n s (up x) := by
    simp only [translate, row, up, shiftF, add_right_comm x.val.n n (1 : ℤ)]
  rw [he]
  exact shift_mono n s h

/-- The simultaneous translations of the levels and the real coordinates. -/
private def shiftLines (n : ℤ) (s : ℝ) : Point ≃ₜ Point where
  toFun := translate n s
  invFun := translate (-n) (-s)
  left_inv x := by simp [translate, row]
  right_inv x := by simp [translate, row]
  continuous_toFun := translate_continuous _ _
  continuous_invFun := translate_continuous _ _

/-- Unique homogeneity is inherited from the upper-set topology. -/
theorem unique : UniquelyHomogeneousSpace Point := by
  refine ⟨fun x y ↦ ?_⟩
  let f := shiftLines (y.val.n - x.val.n) (y.val.r - x.val.r)
  have hf : f x = y := by simp [f, shiftLines, translate, row]
  refine ⟨f, hf, fun g hg ↦ ?_⟩
  have he : inherited g = inherited f :=
    (RealLayeredSpace.unique.out x.val y.val).unique (congrArg Point.val hg) (congrArg Point.val hf)
  exact Homeomorph.ext fun z ↦ Point.mk.injEq _ _ |>.mpr
    (congrArg (fun e : X ≃ₜ X ↦ e z.val) he)

/-- A horizontal line has its usual topology. -/
theorem embedding_row (n : ℤ) : IsEmbedding (row n) := by
  refine ⟨⟨TopologicalSpace.ext (funext fun s ↦ propext ?_)⟩,
    fun a b hab ↦ congrArg (fun x ↦ x.val.r) hab⟩
  constructor
  · intro hs
    let U := {x : Point | n < x.val.n ∨ n = x.val.n ∧ x.val.r ∈ s}
    have ho : IsOpen U := by
      refine isOpen_iff.mpr ⟨fun i ↦ ?_, fun x hx y h ↦ ?_⟩
      · exact (isOpen_const (p := n < i)).union ((isOpen_const (p := n = i)).inter hs)
      exact Or.inl ((show n ≤ x.val.n from hx.elim le_of_lt (fun h ↦ h.1.le)).trans_lt
        (level_lt h))
    exact ⟨U, ho, by ext; simp [U, row]⟩
  rintro ⟨V, hv, rfl⟩
  exact (isOpen_iff.mp hv).1 n

/-- In particular a horizontal line contains a copy of Cantor space. -/
theorem containsCantorSet : ContainsCantorSet Point :=
  (ContainsCantorSet.of_polish (X := ℝ) not_countable).embedding (embedding_row 0)

/-- Mutual specialization would make the levels increase in both directions. -/
theorem t0 : T0Space Point := by
  apply (t0Space_iff_inseparable _).mpr
  intro x y h
  by_contra hn
  exact (level_lt (strict_specializes.mp ⟨h.specializes, hn⟩)).not_ge
    (level_lt (strict_specializes.mp ⟨h.symm.specializes, Ne.symm hn⟩)).le

/-- Moving up one level gives a proper specialization. -/
theorem not_t1 : ¬ T1Space Point := by
  intro h
  obtain ⟨hs, hn⟩ := (strict_specializes (x := row 0 0) (y := row 1 0)).mpr le_rfl
  exact hn hs.eq

/-- The horizontal lines form a countable cover by σ-compact subspaces. -/
theorem sigmaCompact : SigmaCompactSpace Point := by
  have he : ⋃ n, range (row n) = univ := eq_univ_of_forall fun x ↦
    mem_iUnion.mpr ⟨x.val.n, x.val.r, rfl⟩
  rw [← isSigmaCompact_univ_iff, ← he]
  exact isSigmaCompact_iUnion _ fun n ↦ isSigmaCompact_range (embedding_row n).continuous

/-- Every two nonempty open sets contain a point in common. -/
theorem hyperconnected : PreirreducibleSpace Point where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
    have ho (a : X) := Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici a)
    obtain ⟨z, _, hz, hw⟩ := RealLayeredSpace.hyperconnected.isPreirreducible_univ _ _
      (ho (up x)) (ho (up y)) ⟨_, trivial, self_mem_Ici⟩ ⟨_, trivial, self_mem_Ici⟩
    exact ⟨⟨z⟩, trivial, (isOpen_iff.mp hu).2 x hx _ hz, (isOpen_iff.mp hv).2 y hy _ hw⟩

end TopologyByExample.Spaces.LayeredLines
