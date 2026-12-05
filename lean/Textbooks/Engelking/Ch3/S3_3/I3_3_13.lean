import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_3.I2_3_3
import Engelking.Ch2.S2_3.I2_3_7
import Engelking.Ch3.S3_1.I3_1_2
open Set Topology
namespace Engelking

universe u

/-- A subspace `univ` is compact (in Engelking's sense) iff the whole space is. -/
private theorem isCompactSpace_univ_iff' {Y : Type u} [TopologicalSpace Y] :
    IsCompactSpace ↥(univ : Set Y) ↔ IsCompactSpace Y := by
  constructor
  · intro h
    obtain ⟨hT, hC⟩ := isCompactSpace_iff.1 h
    exact isCompactSpace_iff.2 ⟨(Homeomorph.Set.univ Y).symm.isEmbedding.t2Space,
      (Homeomorph.Set.univ Y).compactSpace⟩
  · intro h
    obtain ⟨hT, hC⟩ := isCompactSpace_iff.1 h
    exact isCompactSpace_iff.2 ⟨(Homeomorph.Set.univ Y).isEmbedding.t2Space,
      (Homeomorph.Set.univ Y).symm.compactSpace⟩

/-- A factor of a product is Hausdorff as soon as the product restricted to a set of
pointwise nonempty factors is Hausdorff: each factor embeds as a coordinate slice. -/
private theorem t2Space_of_pi_t2 {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (A : ∀ s, Set (X s)) (hA : ∀ s, (A s).Nonempty) (hT : T2Space ↥(Set.pi univ A)) (s : S) :
    T2Space ↥(A s) := by
  classical
  let p : ∀ t, X t := fun t => (hA t).some
  have hp : ∀ t, p t ∈ A t := fun t => (hA t).some_mem
  let φ : ↥(A s) → ↥(Set.pi univ A) := fun y =>
    ⟨Function.update p s y.1, fun t _ => by
      by_cases h : t = s
      · rw [h]
        simp only [Function.update_self]; exact y.2
      · rw [Function.update_of_ne h]
        exact hp t⟩
  let ψ : ↥(Set.pi univ A) → ↥(A s) := fun z => ⟨z.1 s, z.2 s (mem_univ s)⟩
  have hφ : Continuous φ :=
    Continuous.subtype_mk (continuous_const.update s continuous_subtype_val) _
  have hψ : Continuous ψ :=
    Continuous.subtype_mk ((continuous_apply s).comp continuous_subtype_val) _
  have hLI : Function.LeftInverse ψ φ := fun y => Subtype.ext (by simp [φ, ψ])
  exact (Function.LeftInverse.isEmbedding hLI hψ hφ).t2Space

/-- A product of compact spaces, each given as a subset with a Hausdorff compact subspace
structure, is a compact space. -/
private theorem isCompactSpace_pi_univ {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (C : ∀ s, Set (X s)) (hC : ∀ s, IsCompactSpace ↥(C s)) :
    IsCompactSpace ↥(Set.pi univ C) := by
  refine isCompactSpace_iff.2 ⟨?_, ?_⟩
  · have hT : ∀ s, T2Space ↥(C s) := fun s => (isCompactSpace_iff.1 (hC s)).1
    let f : ↥(Set.pi univ C) → (∀ s, ↥(C s)) := fun z s => ⟨z.1 s, z.2 s (mem_univ s)⟩
    let g : (∀ s, ↥(C s)) → ↥(Set.pi univ C) := fun w => ⟨fun s => (w s).1, fun s _ => (w s).2⟩
    have hf : Continuous f :=
      continuous_pi fun s => Continuous.subtype_mk ((continuous_apply s).comp continuous_subtype_val) _
    have hg : Continuous g :=
      Continuous.subtype_mk (continuous_pi fun s => continuous_subtype_val.comp (continuous_apply s)) _
    have hLI : Function.LeftInverse g f := fun z => Subtype.ext rfl
    have : ∀ s, T2Space ↥(C s) := hT
    exact (Function.LeftInverse.isEmbedding hLI hg hf).t2Space
  · exact isCompact_iff_compactSpace.1 (isCompact_univ_pi fun s =>
      isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 (hC s)).2)

/-- Core step of the necessity direction. If `U` is a neighbourhood of `q` in a product whose
closure is compact, then there is a finite set of coordinates `I` and open neighbourhoods `W s`
of the coordinates `q s` such that `W s = X s` off `I`, and every `closure (W s)` is compact. -/
private theorem exists_finite_box_compact {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (q : ∀ s, X s) (U : Set (∀ s, X s)) (hU : IsNbhd q U)
    (hc : IsCompactSpace ↥(closure U)) :
    ∃ I : Finset S, ∃ W : ∀ s, Set (X s), (∀ s, IsNbhd (q s) (W s)) ∧
      (∀ s, s ∉ I → W s = univ) ∧ ∀ s, IsCompactSpace ↥(closure (W s)) := by
  classical
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hU.1 q hU.2
  let W : ∀ s, Set (X s) := fun s => if s ∈ I then u s else univ
  have hWo : ∀ s, IsOpen (W s) := by
    intro s
    by_cases hs : s ∈ I
    · simp only [W, hs, ↓reduceIte]; exact (hu s hs).1
    · simp only [W, hs, ↓reduceIte]; exact isOpen_univ
  have hqW : ∀ s, q s ∈ W s := by
    intro s
    by_cases hs : s ∈ I
    · simp only [W, hs, ↓reduceIte]; exact (hu s hs).2
    · simp only [W, hs, ↓reduceIte]; exact mem_univ _
  have hWU : Set.pi univ W ⊆ U := by
    intro z hz
    apply hsub
    rw [Set.mem_pi]
    intro a ha
    rw [Set.mem_pi] at hz
    have h := hz a (mem_univ a)
    have ha' : a ∈ I := Finset.mem_coe.1 ha
    simp only [W, ha', ↓reduceIte] at h
    exact h
  have hsubcl : closure (Set.pi univ W) ⊆ closure U :=
    closure_minimal (hWU.trans subset_closure) isClosed_closure
  have hcl : IsCompact (closure (Set.pi univ W)) :=
    IsCompact.of_isClosed_subset (isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hc).2)
      isClosed_closure hsubcl
  have hT : T2Space ↥(closure (Set.pi univ W)) := by
    have := (isCompactSpace_iff.1 hc).1
    exact (Topology.IsEmbedding.inclusion hsubcl).t2Space
  have hne' : (Set.pi univ fun s => closure (W s)).Nonempty :=
    ⟨q, fun t _ => subset_closure (hqW t)⟩
  rw [closure_pi_eq_pi_closure W] at hcl hT
  have hC : ∀ s, IsCompact (closure (W s)) := by
    intro s
    have h1 := hcl.image (continuous_apply s)
    rwa [Set.eval_image_univ_pi hne'] at h1
  refine ⟨I, W, fun s => ⟨hWo s, hqW s⟩, fun s hs => by simp only [W, hs, ↓reduceIte], fun s => ?_⟩
  exact isCompactSpace_iff.2
    ⟨t2Space_of_pi_t2 (fun t => closure (W t)) (fun t => ⟨q t, subset_closure (hqW t)⟩) hT s,
      isCompact_iff_compactSpace.1 (hC s)⟩

/-- Engelking 3.3.13. A product of a family of non-empty spaces is locally compact if and only if
every factor is locally compact and all but finitely many factors are compact. The index set and the
factors live in the single universe `Type u` (D6). -/
theorem isLocallyCompactSpace_pi_iff {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hne : ∀ s, Nonempty (X s)) :
    IsLocallyCompactSpace (∀ s, X s) ↔
      (∀ s, IsLocallyCompactSpace (X s)) ∧
        ∃ S₀ : Set S, S₀.Finite ∧ ∀ s, s ∉ S₀ → IsCompactSpace (X s) := by
  constructor
  · intro hL
    classical
    let p : ∀ s, X s := fun s => (hne s).some
    have hloc : ∀ s, IsLocallyCompactSpace (X s) := by
      intro s x
      obtain ⟨U, hU, hc⟩ := hL (Function.update p s x)
      obtain ⟨_, W, hW, _, hWc⟩ := exists_finite_box_compact _ U hU hc
      refine ⟨W s, ?_, hWc s⟩
      have h := hW s
      rwa [Function.update_self] at h
    refine ⟨hloc, ?_⟩
    obtain ⟨U, hU, hc⟩ := hL p
    obtain ⟨I, W, _, hWu, hWc⟩ := exists_finite_box_compact p U hU hc
    refine ⟨(I : Set S), I.finite_toSet, fun s hs => ?_⟩
    have hsI : s ∉ I := fun h => hs (Finset.mem_coe.2 h)
    have h1 := hWc s
    rw [hWu s hsI, closure_univ] at h1
    exact isCompactSpace_univ_iff'.1 h1
  · rintro ⟨hloc, S₀, hS₀, hcpt⟩ x
    have hV : ∀ s, ∃ V : Set (X s), IsNbhd (x s) V ∧ IsCompactSpace ↥(closure V) ∧
        (s ∉ S₀ → V = univ) := by
      intro s
      by_cases hs : s ∈ S₀
      · obtain ⟨V, hVn, hVc⟩ := hloc s (x s)
        exact ⟨V, hVn, hVc, fun h => absurd hs h⟩
      · refine ⟨univ, ⟨isOpen_univ, mem_univ _⟩, ?_, fun _ => rfl⟩
        rw [closure_univ]
        exact isCompactSpace_univ_iff'.2 (hcpt s hs)
    choose V hVn hVc hVu using hV
    have hUeq : Set.pi univ V = Set.pi (S₀ : Set S) V := by
      ext z
      simp only [mem_pi, mem_univ, true_implies]
      constructor
      · intro h s hs
        exact h s
      · intro h s
        by_cases hs : s ∈ S₀
        · exact h s hs
        · rw [hVu s hs]
          exact mem_univ _
    refine ⟨Set.pi univ V, ⟨?_, fun s _ => (hVn s).2⟩, ?_⟩
    · rw [hUeq]
      exact isOpen_set_pi hS₀ fun s _ => (hVn s).1
    · rw [closure_pi_eq_pi_closure V]
      exact isCompactSpace_pi_univ (fun s => closure (V s)) fun s => hVc s

end Engelking
