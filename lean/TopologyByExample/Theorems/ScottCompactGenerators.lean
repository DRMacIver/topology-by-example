/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.PSpaces
import Mathlib.Tactic.TypeStar

/-!
# Compact sets in P-spaces and well-filteredness

In a compact P-space no sequence of distinct closed points can have a cluster point.
Consequently, in the T₀ case, the closed points form a finite generating set for
the specialisation order. Applying this inside a compact subspace lets us pass
to the finer topology of all upper sets when applying the Rudin lemma.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A compact P-space has only finitely many closed points. -/
theorem PSpace.finite_closed_points [PSpace X] [CompactSpace X] :
    {x : X | IsClosed ({x} : Set X)}.Finite := by
  by_contra hinf
  let u := Set.Infinite.natEmbedding _ hinf
  let f : ℕ → X := fun i => (u i).val
  have hf : Function.Injective f := Subtype.val_injective.comp u.injective
  obtain ⟨x, _, hx⟩ := isCompact_univ.exists_mapClusterPt_of_frequently
    (f := f) (l := atTop) (Frequently.of_forall fun _ => mem_univ _)
  have he : ∀ᶠ n in atTop, x ≠ f n := by
    by_cases h : ∃ n, x = f n
    · obtain ⟨i, rfl⟩ := h
      exact (eventually_gt_atTop i).mono fun j hj h => (ne_of_lt hj) (hf h)
    exact Eventually.of_forall fun n hn => h ⟨n, hn⟩
  obtain ⟨i, hi⟩ := eventually_atTop.1 he
  let U : ℕ → Set X := fun n => ({f (i + n)} : Set X)ᶜ
  have ho : IsOpen (⋂ n, U n) :=
    PSpace.isOpen_iInter U fun n => (u (i + n)).property.isOpen_compl
  have hm : x ∈ ⋂ n, U n := mem_iInter.2 fun n => hi _ (Nat.le_add_right i n)
  obtain ⟨j, hj, hji⟩ := ((hx.frequently (ho.mem_nhds hm)).and_eventually
    (eventually_ge_atTop i)).exists
  have hn : f j ≠ f (i + (j - i)) := mem_iInter.1 hj (j - i)
  exact hn (congrArg f (Nat.add_sub_of_le hji).symm)

/-- Every compact subspace of a T₀ P-space is generated from finitely many
of its points by going upwards in the specialisation order within the subspace. -/
theorem PSpace.finite_generators [PSpace X] [T0Space X] {K : Set X} (hK : IsCompact K) :
    ∃ F : Set X, F.Finite ∧ F ⊆ K ∧ ∀ x ∈ K, ∃ y ∈ F, SpecLE y x := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let : PSpace K := PSpace.of_isInducing IsInducing.subtypeVal
  refine ⟨_, (PSpace.finite_closed_points (X := K)).image Subtype.val,
    image_subset_iff.mpr (fun x _ => x.property), fun x hx => ?_⟩
  let z : K := ⟨x, hx⟩
  obtain ⟨y, hy, hc⟩ := isClosed_closure.exists_closed_singleton
    (show (closure ({z} : Set K)).Nonempty from ⟨z, subset_closure rfl⟩)
  exact ⟨y, ⟨y, hc, rfl⟩, SpecLE.map continuous_subtypeVal (show SpecLE y z from hy)⟩

@[instance_reducible]
private def specUpper (X : Type*) [TopologicalSpace X] : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∀ y, SpecLE x y → y ∈ U
  isOpen_univ _ _ _ _ := mem_univ _
  isOpen_inter _ _ ha hb x hx y hxy := ⟨ha x hx.1 y hxy, hb x hx.2 y hxy⟩
  isOpen_sUnion _ ho x hx y hxy := by
    obtain ⟨U, hU, hxU⟩ := hx
    exact ⟨U, hU, ho U hU x hxU y hxy⟩

private theorem compact_specUpper [PSpace X] [T0Space X] {K : Set X} (hK : IsCompact K) :
    @IsCompact X (specUpper X) K := by
  obtain ⟨F, hF, hFK, hgen⟩ := PSpace.finite_generators hK
  have hfin : @IsCompact X (specUpper X) F := @Set.Finite.isCompact X (specUpper X) F hF
  refine @isCompact_of_finite_subcover X (specUpper X) K ?_
  intro ι U ho hc
  obtain ⟨s, hs⟩ := @IsCompact.elim_finite_subcover X (specUpper X) F ι hfin U ho (hFK.trans hc)
  refine ⟨s, ?_⟩
  intro x hx
  obtain ⟨y, hy, hyx⟩ := hgen x hx
  obtain ⟨i, hi, hiy⟩ := mem_iUnion₂.mp (hs hy)
  exact mem_iUnion₂.mpr ⟨i, hi, ho i y hiy x hyx⟩

/-- A d-space which is a P-space is well-filtered. Apply the Rudin lemma
in the upper-set topology, where irreducibility gives directedness, and
take the directed supremum in the original topology. -/
theorem wellFilteredSpace_of_dSpace_of_pSpace [DSpace X] [PSpace X] :
    WellFilteredSpace X where
  exists_subset_of_sInter_subset 𝒦 hne hd hk U ho hsub := by
    let : T0Space X := DSpace.t0
    by_contra! h
    have hm : ∀ K ∈ 𝒦, (K ∩ Uᶜ).Nonempty := fun K hK => by
      obtain ⟨x, hx, hxu⟩ := Set.not_subset.mp (h K hK)
      exact ⟨x, hx, hxu⟩
    have hu : @IsOpen X (specUpper X) U :=
      fun _ hx _ hxy => specLE_iff_forall_isOpen.mp hxy U ho hx
    obtain ⟨A, ha, _, hi, hmeet⟩ :=
      @exists_irreducible_closed_inter_nonempty_of_isCompact X (specUpper X)
        𝒦 hne hd (fun K hK => compact_specUpper (hk K hK).1) Uᶜ
        (@IsOpen.isClosed_compl X (specUpper X) U hu) hm
    have hdir : DirectedOn SpecLE A := by
      have hup (x : X) : @IsOpen X (specUpper X) {y | SpecLE x y} :=
        fun _ h _ h' => SpecLE.trans h h'
      intro x hx y hy
      obtain ⟨z, hz, hxz, hyz⟩ := hi.2 _ _ (hup x) (hup y)
        ⟨x, hx, specLE_refl x⟩ ⟨y, hy, specLE_refl y⟩
      exact ⟨z, hz, hxz, hyz⟩
    obtain ⟨s, hs, hsA⟩ := DSpace.exists_lub_and_mem_closure A hi.1 hdir
    apply closure_minimal ha ho.isClosed_compl hsA
    apply hsub
    intro K hK
    obtain ⟨x, hx, hxa⟩ := hmeet K hK
    exact isSaturated_iff_forall_specLE.mp (hk K hK).2 x hx s (hs.1 x hxa)

end TopologyByExample
