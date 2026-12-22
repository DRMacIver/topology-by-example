/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Spaces.Pseudocircle
import TopologyByExample.Theorems.FiniteCovers

/-!
# An extension by connectors between two isolated points

One isolated point lies above all of X. A connector under each original point
also lies below a second isolated point and its own private tip. The connectors
support independent loops, while the tips detect failures of weak Lindelöfness.

Written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Function Set Topology TopologicalSpace Filter CategoryTheory

namespace TopologyByExample

/-- The original space, the two distinguished points, and one connector and tip per point. -/
inductive ConnectorExtension (X : Type*)
  /-- A point of the original space. -/
  | base (x : X)
  /-- The connector under this point. -/
  | gate (x : X)
  /-- Its private isolated point. -/
  | tip (x : X)
  /-- The common point above the original space. -/
  | hub
  /-- The second common point above the connectors. -/
  | pole

namespace ConnectorExtension

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

instance : TopologicalSpace (ConnectorExtension X) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ (∀ x, base x ∈ U → hub ∈ U) ∧
    ∀ x, gate x ∈ U → base x ∈ U ∧ pole ∈ U ∧ tip x ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ trivial, fun _ _ ↦ ⟨trivial, trivial, trivial⟩⟩
  isOpen_inter _ _ h k := by
    refine ⟨h.1.inter k.1, fun x hx ↦ ⟨h.2.1 x hx.1, k.2.1 x hx.2⟩, fun x hx ↦ ?_⟩
    obtain ⟨a, b, c⟩ := h.2.2 x hx.1
    obtain ⟨d, e, f⟩ := k.2.2 x hx.2
    exact ⟨⟨a, d⟩, ⟨b, e⟩, c, f⟩
  isOpen_sUnion F h := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    · rintro x ⟨U, hu, hx⟩
      exact ⟨U, hu, (h U hu).2.1 x hx⟩
    · rintro x ⟨U, hu, hx⟩
      obtain ⟨a, b, c⟩ := (h U hu).2.2 x hx
      exact ⟨⟨U, hu, a⟩, ⟨U, hu, b⟩, U, hu, c⟩

instance : Nontrivial (ConnectorExtension X) := ⟨⟨hub, pole, by simp⟩⟩

/-- The open sheet over an open part of the original space. -/
def sheet (V : Set X) : Set (ConnectorExtension X) := insert hub (base '' V)

theorem open_sheet {V : Set X} (h : IsOpen V) : IsOpen (sheet V) := by
  refine ⟨?_, fun _ _ ↦ .inl rfl, ?_⟩
  · convert h using 1
    ext
    simp [sheet]
  · simp [sheet]

/-- The arm indexed by x contains the whole base but just one connector and tip. -/
def arm (x : X) : Set (ConnectorExtension X) :=
  insert (gate x) (insert (tip x) (insert pole (sheet univ)))

theorem open_arm (x : X) : IsOpen (arm x) := by
  refine ⟨?_, ?_, ?_⟩
  · convert isOpen_univ (X := X) using 1
    ext
    simp [arm, sheet]
  · simp [arm, sheet]
  · simp [arm, sheet]

omit [TopologicalSpace X] in
theorem arms_cover [Nonempty X] (p : ConnectorExtension X) : ∃ x, p ∈ arm x := by
  cases p with
  | gate x | tip x | base x => exact ⟨x, by simp [arm, sheet]⟩
  | hub | pole => exact ⟨Classical.arbitrary X, by simp [arm, sheet]⟩

theorem open_tip (x : X) : IsOpen ({tip x} : Set (ConnectorExtension X)) := by
  refine ⟨?_, by simp⟩
  convert isOpen_empty (X := X) using 1
  ext
  simp

theorem not_weaklyLindelof [Uncountable X] : ¬WeaklyLindelofSpace (ConnectorExtension X) := by
  intro h
  obtain ⟨s, hs, hd⟩ := WeaklyLindelofSpace.elim arm open_arm arms_cover (X := ConnectorExtension X)
  apply not_countable_univ (α := X)
  refine hs.mono fun x _ ↦ ?_
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hd.mem_of_isOpen_singleton (open_tip x))
  have : x = y := by simpa [arm, sheet] using hxy
  exact this.symm ▸ hy

/-- A compact set can encounter only finitely many connectors. -/
theorem finite_connectors {K : Set (ConnectorExtension X)} (hk : IsCompact K) :
    (gate ⁻¹' K).Finite := by
  cases isEmpty_or_nonempty X with
  | inl h => exact Set.toFinite _
  | inr h =>
    obtain ⟨s, hs⟩ := hk.elim_finite_subcover arm open_arm
      (fun p _ ↦ mem_iUnion.mpr (arms_cover p))
    refine s.finite_toSet.subset fun x hx ↦ ?_
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hs hx)
    have : x = y := by simpa [arm, sheet] using hxy
    exact this.symm ▸ hy

/-- Extend a map by transporting both indexed families. -/
def map (f : X → Y) : ConnectorExtension X → ConnectorExtension Y
  | base x => base (f x)
  | gate x => gate (f x)
  | tip x => tip (f x)
  | hub => hub
  | pole => pole

omit [TopologicalSpace X] in
@[simp] theorem map_id : map (id : X → X) = id := by
  funext p
  cases p <;> rfl

omit [TopologicalSpace X] [TopologicalSpace Y] in
theorem map_comp {Z : Type*} (f : X → Y) (g : Y → Z) :
    map (g ∘ f) = map g ∘ map f := by
  funext p
  cases p <;> rfl

theorem continuous_map {f : X → Y} (h : Continuous f) : Continuous (map f) :=
  continuous_def.mpr fun _ ho ↦
    ⟨ho.1.preimage h, fun x hx ↦ ho.2.1 (f x) hx, fun x hx ↦ ho.2.2 (f x) hx⟩

/-- The induced homeomorphism. -/
def lift (e : X ≃ₜ Y) : ConnectorExtension X ≃ₜ ConnectorExtension Y where
  toFun := map e
  invFun := map e.symm
  left_inv p := by cases p <;> simp [map]
  right_inv p := by cases p <;> simp [map]
  continuous_toFun := continuous_map e.continuous
  continuous_invFun := continuous_map e.symm.continuous

theorem orbits [FinitelyManyOrbitsSpace X] : FinitelyManyOrbitsSpace (ConnectorExtension X) := by
  obtain ⟨S, hS, h⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (inferInstance : FinitelyManyOrbitsSpace X)
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
    ⟨insert hub (insert pole (base '' S ∪ gate '' S ∪ tip '' S)),
      (((hS.image _).union (hS.image _)).union (hS.image _)).insert _ |>.insert _, ?_⟩
  rintro (x | x | x | _ | _)
  · obtain ⟨s, hs, e, rfl⟩ := h x
    exact ⟨base s, by simp [hs], lift e, rfl⟩
  · obtain ⟨s, hs, e, rfl⟩ := h x
    exact ⟨gate s, by simp [hs], lift e, rfl⟩
  · obtain ⟨s, hs, e, rfl⟩ := h x
    exact ⟨tip s, by simp [hs], lift e, rfl⟩
  · exact ⟨hub, by simp, Homeomorph.refl _, rfl⟩
  · exact ⟨pole, by simp, Homeomorph.refl _, rfl⟩


section Loops

open Pseudocircle

/-- Mark one connector and collapse the rest to the second lower point. -/
noncomputable def detect (x : X) : ConnectorExtension X → Pseudocircle := by
  classical
  exact fun p ↦ match p with
    | base _ | hub => b₀
    | pole | tip _ => b₁
    | gate y => if y = x then a₀ else a₁

theorem continuous_detect (x : X) : Continuous (detect x) := by
  refine continuous_def.mpr fun U hu ↦ ⟨hu.preimage (continuous_const (y := b₀)),
    fun _ h ↦ h, fun y hy ↦ ?_⟩
  have hl : IsLow (detect x (gate y)) := by simp only [detect]; split <;> trivial
  have hop (b : Pseudocircle) (hb : ¬IsLow b) : b ∈ U :=
    Pseudocircle.isOpen_iff.mp hu (Pseudocircle.le_def.mpr (.inr ⟨hl, hb⟩)) hy
  exact ⟨hop b₀ id, hop b₁ id, hop b₁ id⟩

/-- The pseudocircle subspace using a given pair of connectors. -/
def loopSection (x y : X) : Pseudocircle → ConnectorExtension X
  | a₀ => gate x
  | a₁ => gate y
  | b₀ => hub
  | b₁ => pole

theorem continuous_loopSection (x y : X) : Continuous (loopSection x y) := by
  refine continuous_def.mpr fun U hu ↦ Pseudocircle.isOpen_iff.mpr ?_
  intro a b hab ha
  rcases Pseudocircle.le_def.mp hab with rfl | ⟨hla, hlb⟩
  · exact ha
  cases a <;> cases b <;> simp only [IsLow, not_true] at hla hlb
  · exact hu.2.1 x (hu.2.2 x ha).1
  · exact (hu.2.2 x ha).2.1
  · exact hu.2.1 y (hu.2.2 y ha).1
  · exact (hu.2.2 y ha).2.1

omit [TopologicalSpace X] in
theorem leftInverse_detect {x y : X} (h : y ≠ x) : LeftInverse (detect x) (loopSection x y) := by
  intro z
  cases z <;> simp [loopSection, detect, h]

private theorem avoided_loop (p : Path b₀ b₀) (h : ∀ t, p t ≠ a₀) :
    p.Homotopic (Path.refl b₀) := by
  let Y := ↥({a₀}ᶜ : Set Pseudocircle)
  have : HasFocalPoint Y := by
    refine ⟨⟨⟨a₁, by decide⟩, fun z ↦ ?_⟩⟩
    refine (show IsInducing (Subtype.val : Y → Pseudocircle) from
      IsInducing.subtypeVal).specializes_iff.mp ?_
    apply Topology.IsUpperSet.specializes_iff_le.mpr
    change a₁ ≤ z.val
    obtain ⟨z, hz⟩ := z
    change z ≠ a₀ at hz
    revert hz
    cases z <;> decide
  have : ContractibleSpace Y := HasFocalPoint.contractible
  let z : Y := ⟨b₀, by decide⟩
  let q : Path z z :=
    { toFun := fun t ↦ ⟨p t, h t⟩
      continuous_toFun := p.continuous.subtype_mk _
      source' := Subtype.ext p.source
      target' := Subtype.ext p.target }
  exact (SimplyConnectedSpace.paths_homotopic q (Path.refl z)).map
    ⟨Subtype.val, continuous_subtypeVal⟩

/-- The induced homomorphisms all have the same domain and codomain. -/
noncomputable def test (x : X) :
    FundamentalGroup (ConnectorExtension X) hub →* FundamentalGroup Pseudocircle b₀ :=
  FundamentalGroup.map ⟨detect x, continuous_detect x⟩ hub

/-- Every class is killed by almost all detectors. -/
theorem eventually_trivial (g : FundamentalGroup (ConnectorExtension X) hub) :
    ∀ᶠ x in cofinite, test x g = 1 := by
  rcases g with ⟨q⟩
  refine Quotient.inductionOn q fun p ↦ ?_
  have hf := finite_connectors (isCompact_range p.continuous)
  filter_upwards [hf.compl_mem_cofinite] with x hx
  refine congrArg End.of (Quotient.sound (avoided_loop (p.map (continuous_detect x)) ?_))
  intro t ht
  have hz : p t ≠ gate x := fun h ↦ hx ⟨t, h⟩
  change detect x (p t) = a₀ at ht
  generalize p t = z at hz ht
  cases z <;> simp_all [detect]

/-- Every detector is onto by the section on a pair of connectors. -/
theorem test_surjective [Nontrivial X] (x : X) : Surjective (test x) := by
  obtain ⟨y, hy⟩ := exists_ne x
  rintro ⟨q⟩
  refine Quotient.inductionOn q fun p ↦ ?_
  refine ⟨FundamentalGroup.fromPath
    (Path.Homotopic.Quotient.mk (p.map (continuous_loopSection x y))), ?_⟩
  have he : (p.map (continuous_loopSection x y)).map (continuous_detect x) = p := by
    ext t
    exact leftInverse_detect hy (p t)
  exact congrArg End.of (congrArg Path.Homotopic.Quotient.mk he)

/-- No finite generating set can have full image under every detector. -/
theorem not_fg [Infinite X] :
    ¬ FinitelyGeneratedFundamentalGroupSpace (ConnectorExtension X) := by
  intro h
  obtain ⟨S, hs, hf⟩ := Group.fg_iff.mp (h.out hub)
  obtain ⟨x, hx⟩ := ((eventually_all_finite hf).mpr fun g _ ↦ eventually_trivial g).exists
  have hk : Subgroup.closure S ≤ (test x).ker :=
    (Subgroup.closure_le _).mpr fun _ hg ↦ hx _ hg
  rw [hs] at hk
  obtain ⟨e⟩ := Pseudocircle.fundamentalGroup b₀
  obtain ⟨v, hv⟩ := exists_ne (1 : Multiplicative ℤ)
  obtain ⟨g, hg⟩ := (e.surjective.comp (test_surjective x)) v
  have he : test x g = 1 := hk (Subgroup.mem_top g)
  exact hv (hg.symm.trans ((congrArg e he).trans e.map_one))

end Loops

section Symmetry

private theorem open_hub : IsOpen ({hub} : Set (ConnectorExtension X)) := by
  simpa [sheet] using (open_sheet (isOpen_empty (X := X)))

private theorem open_pole : IsOpen ({pole} : Set (ConnectorExtension X)) := by
  refine ⟨?_, by simp⟩
  convert isOpen_empty (X := X) using 1
  ext
  simp

private theorem gate_closed (x : X) : IsClosed ({gate x} : Set (ConnectorExtension X)) := by
  refine isOpen_compl_iff.mp ⟨?_, by simp⟩
  convert isOpen_univ (X := X) using 1
  ext
  simp

private theorem base_neither (x : X) :
    ¬ IsOpen ({base x} : Set (ConnectorExtension X)) ∧
    ¬ IsClosed ({base x} : Set (ConnectorExtension X)) := by
  constructor
  · intro h
    exact absurd (h.2.1 x rfl) (by simp)
  · intro h
    exact (h.isOpen_compl.2.2 x (by simp)).1 rfl

private theorem sends_base (e : ConnectorExtension X ≃ₜ ConnectorExtension X) (x : X) :
    ∃ y, e (base x) = base y := by
  obtain ⟨hu, hc⟩ := base_neither x
  rw [← e.isOpen_image, image_singleton] at hu
  rw [← e.isClosed_image, image_singleton] at hc
  generalize e (base x) = p at *
  cases p with
  | base y => exact ⟨y, rfl⟩
  | gate y => exact (hc (gate_closed y)).elim
  | tip y => exact (hu (open_tip y)).elim
  | hub => exact (hu open_hub).elim
  | pole => exact (hu open_pole).elim

private theorem sends_gate (e : ConnectorExtension X ≃ₜ ConnectorExtension X) (x : X) :
    ∃ y, e (gate x) = gate y := by
  have hc := gate_closed x
  have hu : ¬ IsOpen ({gate x} : Set (ConnectorExtension X)) :=
    fun h ↦ absurd (h.2.2 x rfl).1 (by simp)
  rw [← e.isOpen_image, image_singleton] at hu
  rw [← e.isClosed_image, image_singleton] at hc
  generalize e (gate x) = p at *
  cases p with
  | base y => exact ((base_neither y).2 hc).elim
  | gate y => exact ⟨y, rfl⟩
  | tip y => exact (hu (open_tip y)).elim
  | hub => exact (hu open_hub).elim
  | pole => exact (hu open_pole).elim

private theorem continuous_on_base (e : ConnectorExtension X ≃ₜ ConnectorExtension X)
    {f : X → X} (h : ∀ x, e (base x) = base (f x)) : Continuous f := by
  refine continuous_def.mpr fun U hu ↦ ?_
  have hv := ((open_sheet hu).preimage e.continuous).1
  convert hv using 1
  ext x
  simp [h, sheet]

private theorem restrict_exists (e : ConnectorExtension X ≃ₜ ConnectorExtension X) :
    ∃ f : X ≃ₜ X, ∀ x, e (base x) = base (f x) := by
  choose f hf using sends_base e
  choose g hg using sends_base e.symm
  refine ⟨⟨⟨f, g, ?_, ?_⟩, continuous_on_base e hf, continuous_on_base e.symm hg⟩, hf⟩
  · intro x
    apply base.inj
    rw [← hg, ← hf, e.symm_apply_apply]
  · intro x
    apply base.inj
    rw [← hf, ← hg, e.apply_symm_apply]

private theorem fixed_hub [Nonempty X] (e : ConnectorExtension X ≃ₜ ConnectorExtension X) :
    e hub = hub := by
  let x := Classical.arbitrary X
  obtain ⟨y, hy⟩ := sends_base e x
  have h : e hub ∈ sheet univ :=
    ((open_sheet isOpen_univ).preimage e.continuous).2.1 x
      (show e (base x) ∈ sheet univ by simp [hy, sheet])
  obtain he | ⟨z, _, hz⟩ := h
  · exact he
  obtain ⟨t, ht⟩ := sends_base e.symm z
  rw [hz, e.symm_apply_apply] at ht
  contradiction

variable [T1Space X] [Nontrivial X]

/-- Both common points are fixed, and the three copies carry the same permutation. -/
theorem lift_surjective : Surjective (lift (X := X) (Y := X)) := by
  intro e
  obtain ⟨f, hf⟩ := restrict_exists e
  have hg (x : X) : e (gate x) = gate (f x) := by
    obtain ⟨y, hy⟩ := sends_gate e x
    have hxy : f x ⤳ y := by
      refine specializes_iff_forall_open.mpr fun V hv hyV ↦ ?_
      let W : Set (ConnectorExtension X) := {p | ∀ z, p = base z ∨ p = gate z → z ∈ V}
      have hW : IsOpen W := by
        refine ⟨?_, ?_, ?_⟩
        · convert hv using 1
          ext
          simp [W]
        · simp [W]
        · simp [W]
      have hmem : gate x ∈ e ⁻¹' W := by simp [hy, W, hyV]
      have hm : e (base x) ∈ W := ((hW.preimage e.continuous).2.2 x hmem).1
      exact hm _ (.inl (hf x))
    rw [hy, specializes_iff_eq.mp hxy]
  have harm (x : X) (z : ConnectorExtension X) (hz : ∀ U : Set (ConnectorExtension X),
      IsOpen U → gate x ∈ U → z ∈ U) : e z ∈ arm (f x) :=
    hz _ ((open_arm (f x)).preimage e.continuous) (by simp [hg, arm])
  have htop (z : ConnectorExtension X) (hne : z ≠ hub)
      (hb : ∀ x, z ≠ base x) (hc : ∀ x, z ≠ gate x) (x : X) (ha : e z ∈ arm (f x)) :
      e z = tip (f x) ∨ e z = pole := by
    rcases ha with h | h | h | h | ⟨y, _, h⟩
    · exact (hc x (e.injective (h.trans (hg x).symm))).elim
    · exact .inl h
    · exact .inr h
    · exact (hne (e.injective (h.trans (fixed_hub e).symm))).elim
    · obtain ⟨t, rfl⟩ := f.surjective y
      exact (hb t (e.injective (h.symm.trans (hf t).symm))).elim
  have hp : e pole = pole := by
    have aux (x : X) := htop pole (by simp) (by simp) (by simp) x
      (harm x pole fun _ h hx ↦ (h.2.2 x hx).2.1)
    obtain ⟨x, y, hxy⟩ := exists_pair_ne X
    exact (aux x).resolve_left fun h ↦ (aux y).elim
      (fun k ↦ hxy (f.injective (tip.inj (h.symm.trans k)))) (fun k ↦ by simp [k] at h)
  refine ⟨f, ?_⟩
  ext p
  cases p with
  | base x => exact (hf x).symm
  | gate x => exact (hg x).symm
  | tip x =>
    have ht := htop (tip x) (by simp) (by simp) (by simp) x
      (harm x (tip x) fun _ h hx ↦ (h.2.2 x hx).2.2)
    exact (ht.resolve_right fun h ↦ by cases e.injective (h.trans hp.symm)).symm
  | hub => exact (fixed_hub e).symm
  | pole => exact hp.symm

theorem torsion [TorsionHomeomorphismGroup X] :
    TorsionHomeomorphismGroup (ConnectorExtension X) := by
  constructor
  intro e
  obtain ⟨f, rfl⟩ := lift_surjective e
  obtain ⟨n, hn, h⟩ := TorsionHomeomorphismGroup.out f
  have hi (m : ℕ) (p : ConnectorExtension X) : (lift f)^[m] p = map (f^[m]) p := by
    induction m with
    | zero => cases p <;> rfl
    | succ m ih =>
      rw [iterate_succ_apply', ih]
      cases p <;> simp only [lift, map, iterate_succ_apply'] <;> rfl
  refine ⟨n, hn, funext fun p ↦ ?_⟩
  rw [hi, h]
  cases p <;> rfl

end Symmetry

end ConnectorExtension
end TopologyByExample
