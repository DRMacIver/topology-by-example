import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u


/-- (i) to (ii): reindex a countable cover by `ℕ` using `ULift`, then group the refinement by index. -/
private theorem cp_imp_ii {X : Type u} [TopologicalSpace X] (h : IsCountablyParacompact X) :
    ∀ U : ℕ → Set X, IsOpenCover U →
      ∃ V : ℕ → Set X, IsOpenCover V ∧ LocallyFiniteFamily V ∧ ∀ i, V i ⊆ U i := by
  intro U hU
  have hU' : ∀ x, ∃ n, x ∈ U n := isCover_iff_forall_exists.1 hU.1
  have hcov : IsOpenCover (fun i : ULift.{u} ℕ => U i.down) :=
    ⟨isCover_iff_forall_exists.2 fun x => by
      obtain ⟨n, hn⟩ := hU' x
      exact ⟨ULift.up n, hn⟩, fun i => hU.2 i.down⟩
  obtain ⟨T, B, hB, href, hlf⟩ := h.2 (ULift.{u} ℕ) inferInstance _ hcov
  choose f hf using href
  refine ⟨fun n => ⋃ t, ⋃ (_ : (f t).down = n), B t, ⟨?_, ?_⟩, ?_, ?_⟩
  · refine isCover_iff_forall_exists.2 fun x => ?_
    obtain ⟨t, ht⟩ := isCover_iff_forall_exists.1 hB.1 x
    exact ⟨(f t).down, mem_iUnion.2 ⟨t, mem_iUnion.2 ⟨rfl, ht⟩⟩⟩
  · intro n
    exact isOpen_iUnion fun t => isOpen_iUnion fun _ => hB.2 t
  · intro x
    obtain ⟨W, hW, hfin⟩ := hlf x
    refine ⟨W, hW, (hfin.image fun t => (f t).down).subset ?_⟩
    intro n hn
    obtain ⟨y, hyW, hyV⟩ := hn
    simp only [mem_iUnion] at hyV
    obtain ⟨t, htn, hyB⟩ := hyV
    exact ⟨t, ⟨y, hyW, hyB⟩, htn⟩
  · intro n y hy
    obtain ⟨t, ht⟩ := mem_iUnion.1 hy
    obtain ⟨htn, hyB⟩ := mem_iUnion.1 ht
    subst htn
    exact hf t hyB

/-- (ii) to (i): a countable cover indexed by `S` is refined by the `ℕ`-indexed one, pulled back along
an injection `S → ℕ`. -/
private theorem ii_imp_cp {X : Type u} [TopologicalSpace X] [T2Space X]
    (h : ∀ U : ℕ → Set X, IsOpenCover U →
      ∃ V : ℕ → Set X, IsOpenCover V ∧ LocallyFiniteFamily V ∧ ∀ i, V i ⊆ U i) :
    IsCountablyParacompact X := by
  refine ⟨inferInstance, fun S hS A hA => ?_⟩
  obtain ⟨e, he⟩ := Countable.exists_injective_nat S
  let U' : ℕ → Set X := fun n => ⋃ s, ⋃ (_ : e s = n), A s
  have hU'o : ∀ n, IsOpen (U' n) := fun n => isOpen_iUnion fun s => isOpen_iUnion fun _ => hA.2 s
  have hU'c : IsCover U' := by
    refine isCover_iff_forall_exists.2 fun x => ?_
    obtain ⟨s, hs⟩ := isCover_iff_forall_exists.1 hA.1 x
    exact ⟨e s, mem_iUnion.2 ⟨s, mem_iUnion.2 ⟨rfl, hs⟩⟩⟩
  obtain ⟨V, hVc, hVlf, hVU⟩ := h U' ⟨hU'c, hU'o⟩
  refine ⟨S, fun s => V (e s) ∩ A s, ⟨?_, ?_⟩, fun s => ⟨s, inter_subset_right⟩, ?_⟩
  · refine isCover_iff_forall_exists.2 fun x => ?_
    obtain ⟨n, hn⟩ := isCover_iff_forall_exists.1 hVc.1 x
    obtain ⟨s, hs⟩ := mem_iUnion.1 (hVU n hn)
    obtain ⟨hes, hxA⟩ := mem_iUnion.1 hs
    refine ⟨s, ?_, hxA⟩
    rw [hes]
    exact hn
  · intro s
    exact (hVc.2 (e s)).inter (hA.2 s)
  · intro x
    obtain ⟨W, hW, hfin⟩ := hVlf x
    refine ⟨W, hW, (hfin.preimage he.injOn).subset fun s hs => ?_⟩
    obtain ⟨y, hyW, hyV, -⟩ := hs
    show (W ∩ V (e s)).Nonempty
    exact ⟨y, hyW, hyV⟩

/-- (ii) to (iii). -/
private theorem ii_imp_iii {X : Type u} [TopologicalSpace X]
    (h : ∀ U : ℕ → Set X, IsOpenCover U →
      ∃ V : ℕ → Set X, IsOpenCover V ∧ LocallyFiniteFamily V ∧ ∀ i, V i ⊆ U i) :
    ∀ W : ℕ → Set X, Monotone W → (∀ i, IsOpen (W i)) → IsCover W →
      ∃ F : ℕ → Set X, (∀ i, IsClosed (F i)) ∧ (∀ i, F i ⊆ W i) ∧ ⋃ i, interior (F i) = univ := by
  intro W hW hWo hWc
  obtain ⟨V, hV, hVlf, hVW⟩ := h W ⟨hWc, hWo⟩
  have hVc : IsCover V := hV.1
  have hVo : ∀ j, IsOpen (V j) := hV.2
  refine ⟨fun i => (⋃ j ∈ Ioi i, V j)ᶜ, ?_, ?_, ?_⟩
  · intro i
    exact isClosed_compl_iff.2 (isOpen_biUnion fun j _ => hVo j)
  · intro i x hx
    obtain ⟨j, hxj⟩ := isCover_iff_forall_exists.1 hVc x
    have hji : j ≤ i := by
      by_contra hc
      exact hx (mem_biUnion (mem_Ioi.2 (not_le.1 hc)) hxj)
    exact hW hji (hVW j hxj)
  · refine eq_univ_iff_forall.2 fun x => ?_
    obtain ⟨U, ⟨hUo, hxU⟩, hfin⟩ := hVlf x
    obtain ⟨N, hN⟩ := hfin.bddAbove
    refine mem_iUnion.2 ⟨N, ?_⟩
    have hsub : U ⊆ (⋃ j ∈ Ioi N, V j)ᶜ := by
      intro y hy hyV
      obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.1 hyV
      have hjS : j ∈ {s | (U ∩ V s).Nonempty} := ⟨y, hy, hyj⟩
      have hjN : j ≤ N := hN hjS
      exact absurd hjN (not_le.2 (mem_Ioi.1 hj))
    exact interior_maximal hsub hUo hxU

/-- (iii) to (ii): the book's construction of `V_i = U_i \ ⋃_{j<i} F_j`. -/
private theorem iii_imp_ii {X : Type u} [TopologicalSpace X]
    (h : ∀ W : ℕ → Set X, Monotone W → (∀ i, IsOpen (W i)) → IsCover W →
      ∃ F : ℕ → Set X, (∀ i, IsClosed (F i)) ∧ (∀ i, F i ⊆ W i) ∧ ⋃ i, interior (F i) = univ)
    (U : ℕ → Set X) (hU : IsOpenCover U) :
    ∃ V : ℕ → Set X, IsOpenCover V ∧ LocallyFiniteFamily V ∧ ∀ i, V i ⊆ U i := by
  classical
  have hWmono : Monotone (fun i => ⋃ j ∈ Iic i, U j) := by
    intro a b hab x hx
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 hx
    exact mem_iUnion₂.2 ⟨j, (mem_Iic.2 ((mem_Iic.1 hj).trans hab)), hxj⟩
  have hWo : ∀ i, IsOpen (⋃ j ∈ Iic i, U j) := fun i => isOpen_biUnion fun j _ => hU.2 j
  have hWc : IsCover (fun i => ⋃ j ∈ Iic i, U j) := by
    refine isCover_iff_forall_exists.2 fun x => ?_
    obtain ⟨j, hj⟩ := isCover_iff_forall_exists.1 hU.1 x
    exact ⟨j, mem_iUnion₂.2 ⟨j, mem_Iic.2 le_rfl, hj⟩⟩
  obtain ⟨F, hFc, hFW, hFint⟩ := h _ hWmono hWo hWc
  refine ⟨fun i => U i ∩ (⋃ j ∈ Iio i, F j)ᶜ, ⟨?_, ?_⟩, ?_, ?_⟩
  · refine isCover_iff_forall_exists.2 fun x => ?_
    have hex : ∃ i, x ∈ U i := isCover_iff_forall_exists.1 hU.1 x
    refine ⟨Nat.find hex, ⟨Nat.find_spec hex, fun hx => ?_⟩⟩
    obtain ⟨j, hj, hxF⟩ := mem_iUnion₂.1 hx
    obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.1 (hFW j hxF)
    exact Nat.find_min hex (lt_of_le_of_lt (mem_Iic.1 hk) (mem_Iio.1 hj)) hxk
  · intro i
    exact (hU.2 i).inter ((Set.finite_Iio i).isClosed_biUnion fun j _ => hFc j).isOpen_compl
  · intro x
    have hx : x ∈ ⋃ i, interior (F i) := by
      rw [hFint]
      exact mem_univ x
    obtain ⟨j, hxj⟩ := mem_iUnion.1 hx
    refine ⟨interior (F j), And.intro isOpen_interior hxj,
      (Set.finite_Iic j).subset fun i hi => ?_⟩
    obtain ⟨y, hy1, hy2⟩ := hi
    show i ∈ Iic j
    rw [mem_Iic]
    by_contra hlt
    exact hy2.2 (mem_iUnion₂.2 ⟨j, mem_Iio.2 (not_le.1 hlt), interior_subset hy1⟩)
  · intro i
    exact inter_subset_left

/-- (iii) to (iv): pass to complements, and apply (iii) to the increasing open sets `(F i)ᶜ`. -/
private theorem iii_imp_iv {X : Type u} [TopologicalSpace X]
    (h : ∀ W : ℕ → Set X, Monotone W → (∀ i, IsOpen (W i)) → IsCover W →
      ∃ F : ℕ → Set X, (∀ i, IsClosed (F i)) ∧ (∀ i, F i ⊆ W i) ∧ ⋃ i, interior (F i) = univ) :
    ∀ F : ℕ → Set X, Antitone F → (∀ i, IsClosed (F i)) → ⋂ i, F i = ∅ →
      ∃ W : ℕ → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, F i ⊆ W i) ∧ ⋂ i, closure (W i) = ∅ := by
  intro F hFa hFc hFe
  have hW : Monotone (fun i => (F i)ᶜ) := fun a b hab => compl_subset_compl.2 (hFa hab)
  have hWo : ∀ i, IsOpen ((F i)ᶜ) := fun i => (hFc i).isOpen_compl
  have hWc : IsCover (fun i => (F i)ᶜ) := by
    show ⋃ i, (F i)ᶜ = univ
    rw [← compl_iInter, hFe, compl_empty]
  obtain ⟨G, hGc, hGW, hGint⟩ := h _ hW hWo hWc
  refine ⟨fun i => (G i)ᶜ, fun i => (hGc i).isOpen_compl, fun i x hx hg => hGW i hg hx, ?_⟩
  simp only [closure_compl]
  rw [← compl_iUnion, hGint, compl_univ]

/-- (iv) to (iii): pass to complements, and apply (iv) to the decreasing closed sets `(W i)ᶜ`. -/
private theorem iv_imp_iii {X : Type u} [TopologicalSpace X]
    (h : ∀ F : ℕ → Set X, Antitone F → (∀ i, IsClosed (F i)) → ⋂ i, F i = ∅ →
      ∃ W : ℕ → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, F i ⊆ W i) ∧ ⋂ i, closure (W i) = ∅) :
    ∀ W : ℕ → Set X, Monotone W → (∀ i, IsOpen (W i)) → IsCover W →
      ∃ F : ℕ → Set X, (∀ i, IsClosed (F i)) ∧ (∀ i, F i ⊆ W i) ∧ ⋃ i, interior (F i) = univ := by
  intro W hWm hWo hWc
  have hFa : Antitone (fun i => (W i)ᶜ) := fun a b hab => compl_subset_compl.2 (hWm hab)
  have hWc' : ⋃ i, W i = univ := hWc
  have hempty : ⋂ i, (W i)ᶜ = ∅ := by
    rw [← compl_iUnion, hWc', compl_univ]
  obtain ⟨G, hGo, hFG, hcl⟩ := h _ hFa (fun i => (hWo i).isClosed_compl) hempty
  refine ⟨fun i => (G i)ᶜ, fun i => isClosed_compl_iff.2 (hGo i),
    fun i x hx => by_contra fun hw => hx (hFG i hw), ?_⟩
  simp only [interior_compl]
  rw [← compl_iInter, hcl, compl_empty]

/-- Engelking 5.2.1. For a Hausdorff space `X`, the following are equivalent: (i) `X` is countably
paracompact; (ii) every countable open cover of `X` has a locally finite open cover `V` such that each
`V i` lies in `U i`; (iii) for every increasing sequence `W` of open sets covering `X`, there are closed sets
`F i ⊆ W i` whose interiors cover `X`; (iv) for every decreasing sequence `F` of closed sets with empty
intersection, there are open sets `W i ⊇ F i` whose closures have empty intersection. -/
theorem countablyParacompact_tfae {X : Type u} [TopologicalSpace X] [T2Space X] :
    List.TFAE
      [ IsCountablyParacompact X,
        ∀ U : ℕ → Set X, IsOpenCover U →
          ∃ V : ℕ → Set X, IsOpenCover V ∧ LocallyFiniteFamily V ∧ ∀ i, V i ⊆ U i,
        ∀ W : ℕ → Set X, Monotone W → (∀ i, IsOpen (W i)) → IsCover W →
          ∃ F : ℕ → Set X, (∀ i, IsClosed (F i)) ∧ (∀ i, F i ⊆ W i) ∧ ⋃ i, interior (F i) = univ,
        ∀ F : ℕ → Set X, Antitone F → (∀ i, IsClosed (F i)) → ⋂ i, F i = ∅ →
          ∃ W : ℕ → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, F i ⊆ W i) ∧ ⋂ i, closure (W i) = ∅ ] := by
  tfae_have 1 → 2 := cp_imp_ii
  tfae_have 2 → 3 := ii_imp_iii
  tfae_have 3 → 2 := iii_imp_ii
  tfae_have 2 → 1 := ii_imp_cp
  tfae_have 3 → 4 := iii_imp_iv
  tfae_have 4 → 3 := iv_imp_iii
  tfae_finish

end Engelking
