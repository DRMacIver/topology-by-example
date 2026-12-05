import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_19
import Engelking.Ch3.S3_3.I3_3_5
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.5.11 (cited from a later section, not proved here). For every non-compact locally
compact space `X`, the weight of its Alexandroff compactification (the one-point compactification
`OnePoint X`, as in `Engelking.alexandroff`) equals the weight of `X`. No separation axiom is
assumed on `X` beyond what `IsLocallyCompactSpace` already gives. -/
def Cited.weight_onePoint_eq_weight : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], IsLocallyCompactSpace X →
    ¬ IsCompactSpace X → weight (OnePoint X) = weight X

/-- A locally compact space is Hausdorff: a point `y` outside the closure of a neighbourhood `U` of
`x` is cut off by `U` and `(closure U)ᶜ`; a point `y` inside the closure is separated from `x`
inside the compact Hausdorff set `closure U`, and the separating sets restrict to open sets of `X`
that are disjoint. -/
private theorem t2Space_of_isLocallyCompactSpace_aux {X : Type u} [TopologicalSpace X]
    (hX : IsLocallyCompactSpace X) : T2Space X := by
  refine ⟨fun x y hxy => ?_⟩
  obtain ⟨U, ⟨hUo, hxU⟩, hc⟩ := hX x
  by_cases hy : y ∈ closure U
  · have hT2 : T2Space ↥(closure U) := (isCompactSpace_iff.1 hc).1
    have hne : (⟨x, subset_closure hxU⟩ : ↥(closure U)) ≠ ⟨y, hy⟩ := by
      intro h
      exact hxy (congrArg Subtype.val h)
    obtain ⟨v1, v2, hv1, hv2, h1, h2, hd⟩ := t2_separation hne
    obtain ⟨W1, hW1, rfl⟩ := isOpen_induced_iff.1 hv1
    obtain ⟨W2, hW2, rfl⟩ := isOpen_induced_iff.1 hv2
    refine ⟨W1 ∩ U, W2, hW1.inter hUo, hW2, ⟨h1, hxU⟩, h2, ?_⟩
    refine Set.disjoint_left.2 fun a ha hb => ?_
    have hmem : a ∈ closure U := subset_closure ha.2
    exact Set.disjoint_left.1 hd
      (show (⟨a, hmem⟩ : ↥(closure U)) ∈ Subtype.val ⁻¹' W1 from ha.1)
      (show (⟨a, hmem⟩ : ↥(closure U)) ∈ Subtype.val ⁻¹' W2 from hb)
  · refine ⟨U, (closure U)ᶜ, hUo, isClosed_closure.isOpen_compl, hxU, hy, ?_⟩
    exact Set.disjoint_left.2 fun a ha hb => hb (subset_closure ha)

/-- A Hausdorff space of finite weight is finite: the map sending a point to the family of basic
sets containing it is injective into the power set of a finite base. -/
private theorem finite_of_weight_lt_aleph0_aux {X : Type u} [TopologicalSpace X] [T2Space X]
    (h : weight X < Cardinal.aleph0) : Finite X := by
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := X)
  have hBfin : B.Finite := Cardinal.lt_aleph0_iff_set_finite.1 (hcard ▸ h)
  have : Finite B := hBfin.to_subtype
  refine Finite.of_injective (fun x : X => ({U : B | x ∈ (U : Set X)} : Set B)) ?_
  intro x y hxy
  by_contra hne
  obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := t2_separation hne
  obtain ⟨V, hV, hxV, hVu⟩ := (isBase_iff_forall_isNbhd.1 hB).2 x u ⟨hu, hxu⟩
  have hmem : (⟨V, hV⟩ : B) ∈ ({U : B | x ∈ (U : Set X)} : Set B) := hxV
  dsimp only at hxy
  rw [hxy] at hmem
  have hyV : y ∈ V := hmem
  exact Set.disjoint_left.1 huv (hVu hyV) hyv

/-- Engelking 3.3.D.remark-3.3.5. The result that `nw(X) = w(X)` for locally compact spaces
(3.3.5) follows from two results: the equality `nw = w` for compact spaces (3.1.19), taken as the
hypothesis `h31`, and the weight of the Alexandroff compactification (3.5.11), taken as the cited
hypothesis `h35`. Neither hypothesis is assumed on `X` itself beyond local compactness. -/
theorem networkWeight_eq_weight_of_isLocallyCompactSpace_of_compact_and_alexandroff
    (h31 : ∀ (Y : Type u) [TopologicalSpace Y], IsCompactSpace Y → networkWeight Y = weight Y)
    (h35 : Cited.weight_onePoint_eq_weight.{u})
    (X : Type u) [TopologicalSpace X] (hX : IsLocallyCompactSpace X) :
    networkWeight X = weight X := by
  by_cases hc : IsCompactSpace X
  · exact h31 X hc
  have hT2 : T2Space X := t2Space_of_isLocallyCompactSpace_aux hX
  have := hT2
  have hLC : LocallyCompactSpace X := isLocallyCompactSpace_iff_locallyCompactSpace.1 hX
  have hYc : IsCompactSpace (OnePoint X) := isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩
  have hw : weight (OnePoint X) = weight X := h35 X hX hc
  have hYnw : networkWeight (OnePoint X) = weight (OnePoint X) := h31 (OnePoint X) hYc
  obtain ⟨𝒩, h𝒩, hcard⟩ := exists_isNetwork_mk_eq_networkWeight (X := X)
  -- The images of the members of a network of `X`, together with the singleton `{∞}`, form a
  -- network of the one-point compactification.
  have hnet : IsNetwork ((fun N : Set X => ((↑) : X → OnePoint X) '' N) '' 𝒩 ∪
      ({{(OnePoint.infty : OnePoint X)}} : Set (Set (OnePoint X)))) := by
    intro z U hU
    induction z using OnePoint.rec with
    | infty =>
      exact ⟨{OnePoint.infty}, Or.inr (mem_singleton _), mem_singleton _,
        singleton_subset_iff.2 hU.2⟩
    | coe x =>
      have hVo : IsOpen ((↑) ⁻¹' U : Set X) := IsOpen.preimage OnePoint.continuous_coe hU.1
      have hxV : x ∈ ((↑) ⁻¹' U : Set X) := hU.2
      obtain ⟨M, hM𝒩, hxM, hMV⟩ := h𝒩 x _ ⟨hVo, hxV⟩
      exact ⟨((↑) : X → OnePoint X) '' M, Or.inl ⟨M, hM𝒩, rfl⟩,
        Set.mem_image_of_mem _ hxM, Set.image_subset_iff.2 hMV⟩
  have hcount : Cardinal.mk ↥
      ((fun N : Set X => ((↑) : X → OnePoint X) '' N) '' 𝒩 ∪
        ({{(OnePoint.infty : OnePoint X)}} : Set (Set (OnePoint X))))
        ≤ Cardinal.mk 𝒩 + 1 := by
    refine (Cardinal.mk_union_le _ _).trans (add_le_add Cardinal.mk_image_le ?_)
    exact (Cardinal.mk_singleton _).le
  have hle : weight X ≤ networkWeight X + 1 := by
    calc weight X = weight (OnePoint X) := hw.symm
      _ = networkWeight (OnePoint X) := hYnw.symm
      _ ≤ Cardinal.mk _ := networkWeight_le_mk hnet
      _ ≤ Cardinal.mk 𝒩 + 1 := hcount
      _ = networkWeight X + 1 := by rw [hcard]
  refine le_antisymm networkWeight_le_weight ?_
  by_cases hκ : Cardinal.aleph0 ≤ networkWeight X
  · calc weight X ≤ networkWeight X + 1 := hle
      _ = networkWeight X := Cardinal.add_one_eq hκ
  · exfalso
    have hlt : networkWeight X < Cardinal.aleph0 := lt_of_not_ge hκ
    have hw_lt : weight X < Cardinal.aleph0 :=
      lt_of_le_of_lt hle (Cardinal.add_lt_aleph0 hlt Cardinal.one_lt_aleph0)
    have := finite_of_weight_lt_aleph0_aux hw_lt
    exact hc (isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩)

end Engelking
