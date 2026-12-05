import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_1.I5_1_6
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.7. In the situation of the proof of 5.1.6, if the locally finite cover by sets
`A t` is made of open sets, then for each index `σ` the union `V σ` of the sets `A t` with `s t = σ`
is open. -/
theorem isOpen_fiberUnion_of_isOpen {X : Type u} [TopologicalSpace X] {S T : Type u}
    (s : T → S) (A : T → Set X) (hA_open : ∀ t, IsOpen (A t)) (hA_cover : ⋃ t, A t = univ) :
    ∀ σ : S, IsOpen (⋃ t ∈ {t | s t = σ}, A t) := by
  -- The cover property is not needed: a union of open sets is open.
  have _ := hA_cover
  intro σ
  exact isOpen_biUnion fun t _ => hA_open t

/-- Engelking 5.1.7. In the situation of the proof of 5.1.6, if the locally finite cover by sets
`A t` is made of open sets, then for each index `σ` the closure of the union `V σ` of the sets
`A t` with `s t = σ` is the union of the closures of those sets. -/
theorem closure_fiberUnion_eq_iUnion_closure_of_locallyFinite {X : Type u} [TopologicalSpace X]
    {S T : Type u} (s : T → S) (A : T → Set X) (hA_open : ∀ t, IsOpen (A t))
    (hA_cover : ⋃ t, A t = univ) (hA_lf : LocallyFiniteFamily A) :
    ∀ σ : S, closure (⋃ t ∈ {t | s t = σ}, A t) = ⋃ t ∈ {t | s t = σ}, closure (A t) := by
  have _ := hA_open
  have _ := hA_cover
  intro σ
  -- The subfamily indexed by the fibre over `σ` is locally finite, since preimages of finite sets
  -- under the inclusion of the fibre are finite.
  have hsub : LocallyFiniteFamily (fun t : {t // s t = σ} => A t.1) := by
    intro x
    obtain ⟨N, hN, hfin⟩ := hA_lf x
    exact ⟨N, hN, Set.Finite.preimage Subtype.val_injective.injOn hfin⟩
  have h1 := closure_iUnion_eq_iUnion_closure_of_locallyFiniteFamily _ hsub
  have e1 : (⋃ t ∈ {t | s t = σ}, A t) = ⋃ t : {t // s t = σ}, A t.1 := by
    ext x
    simp
  have e2 : (⋃ t ∈ {t | s t = σ}, closure (A t)) = ⋃ t : {t // s t = σ}, closure (A t.1) := by
    ext x
    simp
  rw [e1, e2]
  exact h1

/-- Engelking 5.1.7. In a paracompact space, every open cover indexed by `S` has a locally finite
open cover indexed by the same `S` whose members have closures inside the corresponding members of
the given cover. -/
theorem exists_locallyFinite_open_cover_closure_subset {X : Type u} [TopologicalSpace X]
    (hX : IsParacompact X) {S : Type u} (U : S → Set X) (hU_open : ∀ s, IsOpen (U s))
    (hU_cover : ⋃ s, U s = univ) :
    ∃ V : S → Set X, (∀ s, IsOpen (V s)) ∧ (⋃ s, V s = univ) ∧ LocallyFiniteFamily V ∧
      ∀ s, closure (V s) ⊆ U s := by
  -- Engelking's paracompact spaces are Hausdorff, hence normal and regular.
  have hPC : ParacompactSpace X := (isParacompact_iff.1 hX).2
  have hT2 : T2Space X := (isParacompact_iff.1 hX).1
  have : NormalSpace X := NormalSpace.of_paracompactSpace_r1Space
  have hReg : RegularSpace X := inferInstance
  -- Regularity: every point has an open neighbourhood whose closure lies in some member of `U`.
  have hpt : ∀ x : X, ∃ σ : S, ∃ V : Set X, x ∈ V ∧ IsOpen V ∧ closure V ⊆ U σ := by
    intro x
    obtain ⟨σ, hσ⟩ := mem_iUnion.1 (show x ∈ ⋃ σ, U σ from by rw [hU_cover]; exact mem_univ x)
    obtain ⟨V, ⟨hxV, hVo⟩, hcl⟩ := (hasBasis_opens_closure x).mem_iff.1 ((hU_open σ).mem_nhds hσ)
    exact ⟨σ, V, hxV, hVo, hcl⟩
  choose σ V hxV hVo hcl using hpt
  have hVcov : IsOpenCover V := by
    unfold IsOpenCover IsCover
    exact ⟨eq_univ_of_forall fun x => mem_iUnion.2 ⟨x, hxV x⟩, hVo⟩
  -- Take a locally finite open refinement `{B t}` of the open cover `{V x}_{x ∈ X}`.
  obtain ⟨T, B, hBo, hBref, hBlf⟩ := (hX.2 : ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
    ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧ LocallyFiniteFamily B)
    X V hVcov
  unfold IsRefinement at hBref
  choose r hr using hBref
  -- Each `closure (B t)` lies in `U (σ (r t))`.
  have hBcl : ∀ t, closure (B t) ⊆ U (σ (r t)) := fun t =>
    (closure_mono (hr t)).trans (hcl (r t))
  refine ⟨fun τ => ⋃ t ∈ {t | σ (r t) = τ}, B t, ?_, ?_, ?_, ?_⟩
  · -- Each fibre union is open.
    exact isOpen_fiberUnion_of_isOpen (fun t => σ (r t)) B hBo.2 hBo.1
  · -- The fibre unions cover `X`.
    refine eq_univ_of_forall fun x => ?_
    obtain ⟨t, ht⟩ := isCover_iff_forall_exists.1 hBo.1 x
    exact mem_iUnion.2 ⟨σ (r t), mem_iUnion₂.2 ⟨t, rfl, ht⟩⟩
  · -- Local finiteness: only the indices `σ (r t)` with `t` near a point can meet a neighbourhood.
    intro x
    obtain ⟨N, hN, hfin⟩ := hBlf x
    refine ⟨N, hN, (hfin.image (fun t => σ (r t))).subset ?_⟩
    rintro τ ⟨y, hyN, hy⟩
    obtain ⟨t, ht, hyt⟩ := mem_iUnion₂.1 hy
    exact ⟨t, ⟨y, hyN, hyt⟩, ht⟩
  · -- The closure of each fibre union is the union of the closures, which lies in `U τ`.
    intro τ
    have h2 := closure_fiberUnion_eq_iUnion_closure_of_locallyFinite (fun t => σ (r t)) B hBo.2
      hBo.1 hBlf τ
    rw [h2]
    refine iUnion₂_subset fun t ht => ?_
    have ht' : σ (r t) = τ := ht
    have := hBcl t
    rw [ht'] at this
    exact this

end Engelking
