import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_5.I2_5_5
import Engelking.Ch3.S3_3.I3_3_21
open Set Topology
namespace Engelking

universe u

-- LOCAL DEF
/-- Engelking 3.4.11. Local construction: the inverse limit `lim S(X)` of the system
`S(X) = {Y^C, π^{C₁}_{C₂}, 𝒵(X)}`, where `𝒵(X)` is `nonemptyCompactFamily X` ordered by inclusion,
each `Y^C` carries the compact-open topology, and `π^{C₁}_{C₂}` is `piMap`. It is realised as the
subspace of the product `∏_{C ∈ 𝒵(X)} Y^C` of the threads, i.e. the families compatible with the
bonding maps. It is a local definition because the glossary's `InverseSystem` structure needs total
bonding maps, which cannot be written when `Y` is empty. -/
abbrev CompactOpenInvLimit (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] : Type u :=
  {x : ∀ Z : ↥(nonemptyCompactFamily X), C(↥(Z.1), Y) //
    ∀ (Z₁ Z₂ : ↥(nonemptyCompactFamily X)) (h : Z₂.1 ⊆ Z₁.1), piMap h (x Z₁) = x Z₂}

/-- The one-point member `{p}` of `𝒵(X)`. -/
private def i3411Sing {X : Type u} [TopologicalSpace X] (p : X) : ↥(nonemptyCompactFamily X) :=
  ⟨{p}, Set.singleton_nonempty p,
    isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 isCompact_singleton⟩⟩

/-- Threads agree at a point of a member: the value at `p` of `x Z` equals the value of the
thread indexed by `{p}`. -/
private theorem i3411_compat_apply {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (x : CompactOpenInvLimit X Y) (Z : ↥(nonemptyCompactFamily X)) {p : X} (hp : p ∈ (Z : Set X)) :
    x.1 Z ⟨p, hp⟩ = x.1 (i3411Sing p) ⟨p, Set.mem_singleton p⟩ :=
  congrArg (fun g : C(↥(i3411Sing p).1, Y) => g ⟨p, Set.mem_singleton p⟩)
    (x.2 Z (i3411Sing p) (Set.singleton_subset_iff.2 hp))

/-- The value of a compatible family at a point `p` of `X`. -/
private def i3411Point {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (x : CompactOpenInvLimit X Y) (p : X) : Y :=
  x.1 (i3411Sing p) ⟨p, Set.mem_singleton p⟩

private theorem i3411Point_eq {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (x : CompactOpenInvLimit X Y) (Z : ↥(nonemptyCompactFamily X)) {p : X} (hp : p ∈ (Z : Set X)) :
    i3411Point x p = x.1 Z ⟨p, hp⟩ :=
  (i3411_compat_apply x Z hp).symm

/-- The glued map is continuous: by the k-space criterion (3.3.21) it suffices to check the
restrictions to compact sets, and each such restriction is a member of the thread family. -/
private theorem i3411_continuous_point {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsKSpace X) (x : CompactOpenInvLimit X Y) : Continuous (i3411Point x) := by
  rw [continuous_iff_forall_compact_restrict_continuous hX]
  intro Z hZ
  by_cases hne : Z.Nonempty
  · let Zs : ↥(nonemptyCompactFamily X) := ⟨Z, hne, hZ⟩
    exact (x.1 Zs).continuous.congr fun z => (i3411Point_eq x Zs z.2).symm
  · have : IsEmpty ↥Z := ⟨fun z => hne ⟨z.1, z.2⟩⟩
    exact continuous_of_discreteTopology

/-- The inverse direction: glue a compatible family into a continuous map `X → Y`. -/
private def i3411Glue {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] (hX : IsKSpace X)
    (x : CompactOpenInvLimit X Y) : C(X, Y) :=
  ⟨i3411Point x, i3411_continuous_point hX x⟩

private theorem i3411Glue_eq {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsKSpace X) (x : CompactOpenInvLimit X Y) (Z : ↥(nonemptyCompactFamily X))
    {p : X} (hp : p ∈ (Z : Set X)) : i3411Glue hX x p = x.1 Z ⟨p, hp⟩ :=
  i3411Point_eq x Z hp

/-- The forward direction: restrict a continuous map to each member of `𝒵(X)`. -/
private def i3411Restrict {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (f : C(X, Y)) : CompactOpenInvLimit X Y :=
  ⟨fun Z => f.restrict (Z : Set X), fun _ _ _ => ContinuousMap.ext fun _ => rfl⟩

private theorem i3411_glue_restrict {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsKSpace X) (f : C(X, Y)) : i3411Glue hX (i3411Restrict f) = f :=
  ContinuousMap.ext fun _ => rfl

private theorem i3411_restrict_glue {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsKSpace X) (x : CompactOpenInvLimit X Y) : i3411Restrict (i3411Glue hX x) = x :=
  Subtype.ext (funext fun Z => ContinuousMap.ext fun z => i3411Glue_eq hX x Z z.2)

private theorem i3411_continuous_restrict {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] :
    Continuous (i3411Restrict : C(X, Y) → CompactOpenInvLimit X Y) :=
  continuous_induced_rng.2 (continuous_pi fun Z => ContinuousMap.continuous_restrict (Z : Set X))

/-- Preimage of a basic set `M(C, U)` for a nonempty compact `C`, under the glued map. -/
private theorem i3411_isOpen_preimage_nonempty {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hX : IsKSpace X) (Zc : ↥(nonemptyCompactFamily X)) {U : Set Y}
    (hU : IsOpen U) : IsOpen (i3411Glue hX ⁻¹' Mset (Zc : Set X) U) := by
  have : CompactSpace ↥(Zc : Set X) := Zc.2.2.2
  have hcont : Continuous (fun y : (∀ Z : ↥(nonemptyCompactFamily X), C(↥(Z : Set X), Y)) =>
      y Zc) := continuous_apply Zc
  have hV := hcont.isOpen_preimage _ (isOpen_Mset_of_compact isCompact_univ hU)
  have hpre : i3411Glue hX ⁻¹' Mset (Zc : Set X) U =
      Subtype.val ⁻¹' ((fun y => y Zc) ⁻¹' Mset (univ : Set ↥(Zc : Set X)) U) := by
    ext x
    change i3411Glue hX x ∈ Mset (Zc : Set X) U ↔ x.1 Zc ∈ Mset univ U
    rw [mem_Mset_iff, mem_Mset_iff]
    constructor
    · intro h q _
      have := h q.1 q.2
      rw [i3411Glue_eq hX x Zc q.2] at this
      exact this
    · intro h p hp
      rw [i3411Glue_eq hX x Zc hp]
      exact h ⟨p, hp⟩ (Set.mem_univ _)
  rw [hpre]
  exact continuous_subtype_val.isOpen_preimage _ hV

private theorem i3411_isOpen_preimage {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsKSpace X) {C : Set X} {U : Set Y} (hC : IsCompact C) (hU : IsOpen U) :
    IsOpen (i3411Glue hX ⁻¹' Mset C U) := by
  rcases C.eq_empty_or_nonempty with rfl | hne
  · have : i3411Glue hX ⁻¹' Mset (∅ : Set X) U = univ :=
      Set.eq_univ_of_forall fun x => show i3411Glue hX x ∈ Mset (∅ : Set X) U from
        mem_Mset_iff.2 fun p hp => by simp at hp
    rw [this]
    exact isOpen_univ
  · have : T2Space X := hX.1
    exact i3411_isOpen_preimage_nonempty hX
      ⟨C, hne, isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hC⟩⟩ hU

private theorem i3411_continuous_glue {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsKSpace X) : Continuous (i3411Glue hX : CompactOpenInvLimit X Y → C(X, Y)) := by
  rw [compactOpen_eq_generateFrom_Mset]
  refine continuous_generateFrom_iff.2 ?_
  rintro _ ⟨C, U, hC, hU, rfl⟩
  exact i3411_isOpen_preimage hX hC hU

/-- Engelking 3.4.11. If `X` is a k-space, then for every topological space `Y` the space `Y^X`
of continuous maps with the compact-open topology is homeomorphic to the inverse limit of the
system whose spaces are the `Y^C`, `C ∈ 𝒵(X)`, each with the compact-open topology, and whose
bonding maps are the restriction maps. -/
theorem nonempty_homeomorph_compactOpen_invLimit_of_isKSpace
    {X : Type u} [TopologicalSpace X] (hX : IsKSpace X) (Y : Type u) [TopologicalSpace Y] :
    Nonempty (C(X, Y) ≃ₜ CompactOpenInvLimit X Y) :=
  ⟨{ toFun := i3411Restrict
     invFun := i3411Glue hX
     left_inv := fun f => i3411_glue_restrict hX f
     right_inv := fun x => i3411_restrict_glue hX x
     continuous_toFun := i3411_continuous_restrict
     continuous_invFun := i3411_continuous_glue hX }⟩

end Engelking
