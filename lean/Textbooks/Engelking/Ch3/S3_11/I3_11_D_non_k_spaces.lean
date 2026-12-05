import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_8.I3_8_13
import Engelking.Ch3.S3_11.I3_11_12

open Set Topology

namespace Engelking

universe u

/-! The example: the points are `ℕ` (as `some n`) together with one extra point `∞ = none`.
Fix a non-principal ultrafilter `p` on `ℕ`. A set `S` is open when `∞ ∉ S`, or when the set of
natural numbers `n` with `some n ∈ S` belongs to `p`. This is a countable space; it is regular, so
Lindelöf, hence realcompact by 3.11.12, and it is not a k-space because `ℕ` is closed in the k-space
sense but not closed. -/

private abbrev PIdx : Type u := ULift.{u} ℕ

private noncomputable def pUlt : Ultrafilter PIdx.{u} := Ultrafilter.of Filter.cofinite

private lemma mem_pUlt_of_finite {s : Set PIdx.{u}} (hs : s.Finite) : sᶜ ∈ pUlt.{u} :=
  Ultrafilter.of_le Filter.cofinite hs.compl_mem_cofinite

private lemma compl_singleton_mem_pUlt (a : PIdx.{u}) : ({a}ᶜ : Set PIdx.{u}) ∈ pUlt.{u} :=
  mem_pUlt_of_finite (Set.finite_singleton a)

private def ptOpen (S : Set (Option PIdx.{u})) : Prop :=
  none ∉ S ∨ Option.some ⁻¹' S ∈ pUlt.{u}

private lemma ptOpen_univ : ptOpen (univ : Set (Option PIdx.{u})) :=
  Or.inr (by rw [Set.preimage_univ]; exact Filter.univ_mem)

private lemma ptOpen_inter {S T : Set (Option PIdx.{u})} (hS : ptOpen S) (hT : ptOpen T) :
    ptOpen (S ∩ T) := by
  rcases hS with hS | hS
  · exact Or.inl fun h => hS h.1
  · rcases hT with hT | hT
    · exact Or.inl fun h => hT h.2
    · exact Or.inr (by rw [Set.preimage_inter]; exact Filter.inter_mem hS hT)

private lemma ptOpen_sUnion {F : Set (Set (Option PIdx.{u}))} (hF : ∀ t ∈ F, ptOpen t) :
    ptOpen (⋃₀ F) := by
  by_cases h : ∃ t ∈ F, none ∈ t
  · obtain ⟨t, ht, hn⟩ := h
    rcases hF t ht with h1 | h1
    · exact absurd hn h1
    · exact Or.inr (Filter.mem_of_superset h1 fun a ha => ⟨t, ht, ha⟩)
  · simp only [not_exists, not_and] at h
    exact Or.inl fun ⟨t, ht, hn⟩ => h t ht hn

private instance ptSpace : TopologicalSpace (Option PIdx.{u}) where
  IsOpen := ptOpen
  isOpen_univ := ptOpen_univ
  isOpen_inter _ _ hS hT := ptOpen_inter hS hT
  isOpen_sUnion _ hF := ptOpen_sUnion hF

private lemma isOpen_ptOpen {S : Set (Option PIdx.{u})} : IsOpen S ↔ ptOpen S := Iff.rfl

private lemma isOpen_singleton_of_ne {x : Option PIdx.{u}} (hx : x ≠ none) :
    IsOpen ({x} : Set (Option PIdx.{u})) :=
  isOpen_ptOpen.2 (Or.inl fun h => hx (Set.mem_singleton_iff.1 h).symm)

private lemma isOpen_compl_singleton (x : Option PIdx.{u}) :
    IsOpen ({x}ᶜ : Set (Option PIdx.{u})) := by
  cases x with
  | none => exact isOpen_ptOpen.2 (Or.inl fun h => h (Set.mem_singleton none))
  | some a =>
    refine isOpen_ptOpen.2 (Or.inr ?_)
    have h : Option.some ⁻¹' ({some a}ᶜ : Set (Option PIdx.{u})) = ({a}ᶜ : Set PIdx.{u}) := by
      ext b
      simp
    rw [h]
    exact compl_singleton_mem_pUlt a

private instance ptT1 : T1Space (Option PIdx.{u}) :=
  ⟨fun x => isOpen_compl_iff.1 (isOpen_compl_singleton x)⟩

private lemma isRegularSpace_pt : IsRegularSpace (Option PIdx.{u}) := by
  refine ⟨inferInstance, fun x F hF hx => ?_⟩
  cases x with
  | none =>
    refine ⟨Fᶜ, F, hF.isOpen_compl, isOpen_ptOpen.2 (Or.inl hx), hx, subset_refl F, ?_⟩
    exact Set.compl_inter_self F
  | some a =>
    refine ⟨{some a}, {some a}ᶜ, isOpen_singleton_of_ne (Option.some_ne_none a),
      isOpen_compl_singleton _, rfl, Set.subset_compl_singleton_iff.2 hx, ?_⟩
    exact Set.inter_compl_self _

private lemma isLindelof_pt : IsLindelofSpace (Option PIdx.{u}) := by
  refine ⟨isRegularSpace_pt, fun {S} U hU => ?_⟩
  have hcov' : (⋃ s, U s) = univ := hU.1
  have hcov : ∀ x, ∃ s, x ∈ U s := fun x => by
    have hx : x ∈ ⋃ s, U s := by
      rw [hcov']
      exact Set.mem_univ x
    exact Set.mem_iUnion.1 hx
  choose g hg using hcov
  exact ⟨Set.range g, Set.countable_range g,
    Set.eq_univ_of_forall fun x => Set.mem_iUnion₂.2 ⟨g x, ⟨x, rfl⟩, hg x⟩⟩

/-- For a compact set `K` and a set `C` of `ℕ` whose complement lies in `p`, only finitely many
points of `K` are of the form `some n` with `n ∈ C`. -/
private lemma finite_inter_some_image {K : Set (Option PIdx.{u})} (hK : IsCompact K)
    {C : Set PIdx.{u}} (hC : Cᶜ ∈ pUlt.{u}) : (K ∩ Option.some '' C).Finite := by
  classical
  let V : Set (Option PIdx.{u}) := {x | x ∉ Option.some '' C}
  have hV : IsOpen V := by
    refine isOpen_ptOpen.2 (Or.inr ?_)
    have h : Option.some ⁻¹' V = Cᶜ := by
      ext a
      refine ⟨fun h hac => h ⟨a, hac, rfl⟩, ?_⟩
      rintro hac ⟨b, hb, hba⟩
      have hab : b = a := Option.some_injective _ hba
      exact hac (hab ▸ hb)
    rw [h]
    exact hC
  have hnoneV : (none : Option PIdx.{u}) ∈ V := by
    show none ∉ Option.some '' C
    rintro ⟨a, -, h⟩
    cases h
  let c : Option PIdx.{u} → Set (Option PIdx.{u}) := fun x => if x ∈ V then V else {x}
  have hc : ∀ x, IsOpen (c x) := by
    intro x
    by_cases hx : x ∈ V
    · simp only [c, hx, ↓reduceIte]
      exact hV
    · simp only [c, hx, ↓reduceIte]
      apply isOpen_singleton_of_ne
      rintro rfl
      exact hx hnoneV
  have hcov : K ⊆ ⋃ x, c x := by
    intro x _
    rw [Set.mem_iUnion]
    refine ⟨x, ?_⟩
    by_cases hx : x ∈ V
    · simp only [c, hx, ↓reduceIte]
    · simp only [c, hx, ↓reduceIte]
      exact Set.mem_singleton x
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover c hc hcov
  refine t.finite_toSet.subset ?_
  rintro s ⟨hsK, a, ha, rfl⟩
  have hs := ht hsK
  rw [Set.mem_iUnion₂] at hs
  obtain ⟨i, hi, hsi⟩ := hs
  by_cases hiV : i ∈ V
  · simp only [c, hiV, ↓reduceIte] at hsi
    exact (hsi ⟨a, ha, rfl⟩).elim
  · simp only [c, hiV, ↓reduceIte] at hsi
    rw [Finset.mem_coe, Set.mem_singleton_iff.1 hsi]
    exact hi

/-- A compact set `K` of the space has only finitely many points of `ℕ`, in the form of the
preimage under `some` being finite. -/
private lemma finite_preimage_some_of_isCompact {K : Set (Option PIdx.{u})} (hK : IsCompact K) :
    (Option.some ⁻¹' K : Set PIdx.{u}).Finite := by
  by_contra hD
  set D : Set PIdx.{u} := Option.some ⁻¹' K with hDdef
  have hDi : D.Infinite := hD
  have : Infinite D := hDi.to_subtype
  let e : ℕ ↪ D := Infinite.natEmbedding D
  let g : ℕ → PIdx.{u} := fun n => (e n : PIdx.{u})
  have hg_inj : Function.Injective g := Subtype.val_injective.comp e.injective
  have hgK : ∀ n, some (g n) ∈ K := fun n => (e n).2
  have hE : (Set.range fun k : ℕ => g (2 * k)).Infinite :=
    Set.infinite_range_of_injective fun a b h => by
      have := hg_inj h
      omega
  have hF : (Set.range fun k : ℕ => g (2 * k + 1)).Infinite :=
    Set.infinite_range_of_injective fun a b h => by
      have := hg_inj h
      omega
  have hEF : ∀ x, x ∈ Set.range (fun k : ℕ => g (2 * k)) →
      x ∉ Set.range (fun k : ℕ => g (2 * k + 1)) := by
    rintro x ⟨a, rfl⟩ ⟨b, hb⟩
    have := hg_inj hb
    omega
  have hmemE : ∀ x ∈ Set.range (fun k : ℕ => g (2 * k)), some x ∈ K := by
    rintro x ⟨k, rfl⟩
    exact hgK _
  have hmemF : ∀ x ∈ Set.range (fun k : ℕ => g (2 * k + 1)), some x ∈ K := by
    rintro x ⟨k, rfl⟩
    exact hgK _
  have key : ∀ G : Set PIdx.{u}, (∀ x ∈ G, some x ∈ K) → G.Infinite → Gᶜ ∈ pUlt.{u} → False := by
    intro G hGK hGi hGc
    have hfin := finite_inter_some_image hK hGc
    have hsub : Option.some '' G ⊆ K ∩ Option.some '' G := fun y hy => by
      obtain ⟨x, hx, rfl⟩ := hy
      exact ⟨hGK x hx, ⟨x, hx, rfl⟩⟩
    have hG : G.Finite :=
      Set.Finite.of_finite_image (hfin.subset hsub) (Option.some_injective _).injOn
    exact hGi hG
  by_cases hEm : Set.range (fun k : ℕ => g (2 * k)) ∈ pUlt.{u}
  · have hFn : Set.range (fun k : ℕ => g (2 * k + 1)) ∉ pUlt.{u} := by
      intro hFm
      obtain ⟨x, hxE, hxF⟩ := Ultrafilter.nonempty_of_mem (Filter.inter_mem hEm hFm)
      exact hEF x hxE hxF
    exact key _ hmemF hF (Ultrafilter.compl_mem_iff_notMem.2 hFn)
  · exact key _ hmemE hE (Ultrafilter.compl_mem_iff_notMem.2 hEm)

/-- For a compact set `K`, the points of `K` other than `∞` form a finite set. -/
private lemma finite_of_isCompact {K : Set (Option PIdx.{u})} (hK : IsCompact K) :
    (K ∩ {x | x ≠ none}).Finite := by
  refine ((finite_preimage_some_of_isCompact hK).image Option.some).subset ?_
  rintro x ⟨hxK, hxne⟩
  obtain ⟨a, rfl⟩ := Option.ne_none_iff_exists'.1 hxne
  exact ⟨a, hxK, rfl⟩

/-- The space is not a k-space: the set of points other than `∞` is not closed, but it has closed
intersections with compact sets, and this transfers through the quotient map. -/
private lemma not_isKSpace_pt : ¬ IsKSpace (Option PIdx.{u}) := by
  rintro ⟨-, Y, τY, f, hloc, hf⟩
  obtain ⟨hcont, hqm⟩ := isQuotientMapping_iff.1 hf
  have hBcl : IsClosed (f ⁻¹' {x : Option PIdx.{u} | x ≠ none}) := by
    refine isClosed_of_closure_subset fun y hy => ?_
    by_contra hyB
    have hfy : f y = none := by
      by_contra h
      exact hyB h
    obtain ⟨U, hUn, hUc⟩ := hloc y
    have hKn : closure U ∈ 𝓝 y :=
      Filter.mem_of_superset (hUn.1.mem_nhds hUn.2) subset_closure
    have hK : IsCompact (closure U) := isCompact_iff_compactSpace.2 hUc.2
    have hfin := finite_of_isCompact (hK.image hcont)
    have hclosedS : IsClosed (f '' closure U ∩ {x : Option PIdx.{u} | x ≠ none}) :=
      hfin.isClosed
    have hsub : f ⁻¹' {x : Option PIdx.{u} | x ≠ none} ∩ closure U ⊆
        f ⁻¹' (f '' closure U ∩ {x : Option PIdx.{u} | x ≠ none}) := by
      rintro b ⟨hbB, hbK⟩
      exact ⟨mem_image_of_mem f hbK, hbB⟩
    have hcl : closure (f ⁻¹' {x : Option PIdx.{u} | x ≠ none} ∩ closure U) ⊆
        f ⁻¹' (f '' closure U ∩ {x : Option PIdx.{u} | x ≠ none}) :=
      closure_minimal hsub (hclosedS.preimage hcont)
    have hyc : y ∈ closure (f ⁻¹' {x : Option PIdx.{u} | x ≠ none} ∩ closure U) := by
      rw [mem_closure_iff_nhds]
      intro t ht
      obtain ⟨z, ⟨hzt, hzK⟩, hzB⟩ :=
        mem_closure_iff_nhds.1 hy (t ∩ closure U) (Filter.inter_mem ht hKn)
      exact ⟨z, hzt, hzB, hzK⟩
    have h3 : f y ∈ f '' closure U ∩ {x : Option PIdx.{u} | x ≠ none} := hcl hyc
    have h4 : f y ∈ {x : Option PIdx.{u} | x ≠ none} := h3.2
    exact h4 hfy
  have hAcl : IsClosed {x : Option PIdx.{u} | x ≠ none} := hqm.isClosed_preimage.1 hBcl
  have hnone : (none : Option PIdx.{u}) ∈ closure {x : Option PIdx.{u} | x ≠ none} := by
    rw [mem_closure_iff_nhds]
    intro t ht
    obtain ⟨U, hUt, hUo, hnU⟩ := mem_nhds_iff.1 ht
    have hU : Option.some ⁻¹' U ∈ pUlt.{u} :=
      (isOpen_ptOpen.1 hUo).resolve_left (fun h => h hnU)
    obtain ⟨a, ha⟩ := Ultrafilter.nonempty_of_mem hU
    exact ⟨some a, hUt (show some a ∈ U from ha), Option.some_ne_none a⟩
  rw [hAcl.closure_eq] at hnone
  exact (hnone : (none : Option PIdx.{u}) ≠ none) rfl

/-- Engelking 3.11.D.non-k-spaces. There exist realcompact spaces that are not k-spaces. -/
theorem exists_isRealcompactSpace_and_not_isKSpace :
    ∃ (X : Type u) (τ : TopologicalSpace X), @IsRealcompactSpace X τ ∧ ¬ @IsKSpace X τ :=
  ⟨Option PIdx.{u}, inferInstance, isRealcompactSpace_of_isLindelofSpace isLindelof_pt,
    not_isKSpace_pt⟩

end Engelking
