import Engelking.Glossary.Ch8
import Engelking.Ch3.S3_1.I3_1_3
import Engelking.Ch8.S8_4.I8_4_1
import Engelking.Ch8.S8_4.I8_4_2
import Engelking.Ch8.S8_4.I8_4_4
open Set Topology
namespace Engelking

universe u

/-- The relation "the closures meet" is a proximity on a compact (Hausdorff) space. Its (P3) clause uses
that singletons are closed. -/
private lemma closeRel_isProximity {X : Type u} [TopologicalSpace X] [T2Space X] [CompactSpace X] :
    IsProximity (fun A B : Set X => (closure A ∩ closure B).Nonempty) where
  symm := by
    rintro A B ⟨x, hA, hB⟩
    exact ⟨x, hB, hA⟩
  union_right := by
    intro A B C
    constructor
    · rintro ⟨x, hA, hx⟩
      rw [closure_union] at hx
      rcases hx with hB | hC
      · exact Or.inl ⟨x, hA, hB⟩
      · exact Or.inr ⟨x, hA, hC⟩
    · rintro (⟨x, hA, hB⟩ | ⟨x, hA, hC⟩)
      · exact ⟨x, hA, by rw [closure_union]; exact Or.inl hB⟩
      · exact ⟨x, hA, by rw [closure_union]; exact Or.inr hC⟩
  singleton := by
    intro x y
    have hc : ∀ a : X, closure ({a} : Set X) = {a} := fun a => isClosed_singleton.closure_eq
    show (closure {x} ∩ closure {y}).Nonempty ↔ x = y
    rw [hc, hc]
    constructor
    · rintro ⟨z, hz1, hz2⟩
      exact (Set.mem_singleton_iff.1 hz1).symm.trans (Set.mem_singleton_iff.1 hz2)
    · rintro rfl
      exact ⟨x, rfl, rfl⟩
  empty_remote := by
    show ¬ (closure (∅ : Set X) ∩ closure univ).Nonempty
    rw [closure_empty, Set.empty_inter]
    exact Set.not_nonempty_empty
  remote_split := by
    intro A B h
    have h' : ¬ (closure A ∩ closure B).Nonempty := h
    have hd : Disjoint (closure A) (closure B) :=
      Set.disjoint_iff_inter_eq_empty.2 (Set.not_nonempty_iff_eq_empty.1 h')
    obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := normal_separation isClosed_closure isClosed_closure hd
    refine ⟨Uᶜ, Vᶜ, ?_, ?_, ?_⟩
    · show ¬ (closure A ∩ closure Uᶜ).Nonempty
      rw [(isClosed_compl_iff.2 hU).closure_eq]
      rintro ⟨x, hxA, hxU⟩
      exact hxU (hAU hxA)
    · show ¬ (closure B ∩ closure Vᶜ).Nonempty
      rw [(isClosed_compl_iff.2 hV).closure_eq]
      rintro ⟨x, hxB, hxV⟩
      exact hxV (hBV hxB)
    · rw [← Set.compl_inter, Set.disjoint_iff_inter_eq_empty.1 hUV, Set.compl_empty]

/-- For the closure relation, the closure operator (4) is the topological closure (uses T1). -/
private lemma proxClosure_closeRel {X : Type u} [TopologicalSpace X] [T1Space X] (A : Set X) :
    proxClosure (fun A B : Set X => (closure A ∩ closure B).Nonempty) A = closure A := by
  ext x
  show (closure {x} ∩ closure A).Nonempty ↔ x ∈ closure A
  rw [show closure ({x} : Set X) = {x} from isClosed_singleton.closure_eq]
  exact Set.singleton_inter_nonempty

/-- If a proximity `δ` induces the topology of `X`, its closure operator (4) is the topological closure. -/
private lemma proxClosure_eq_closure_of_topology {X : Type u} [tX : TopologicalSpace X]
    {δ : Set X → Set X → Prop} (hδ : IsProximity δ)
    (hopen : ∀ G : Set X, @IsOpen X (proxTopology hδ) G ↔ IsOpen G) (A : Set X) :
    proxClosure δ A = closure A := by
  have heq : proxTopology hδ = tX := TopologicalSpace.ext (funext fun G => propext (hopen G))
  have h := closure_proxTopology_eq hδ A
  rw [heq] at h
  exact h.symm

/-- Disjoint closed sets are remote for any proximity whose closure operator is the topological one. -/
private lemma remote_of_disjoint_closed {X : Type u} [TopologicalSpace X] [CompactSpace X]
    {δ : Set X → Set X → Prop} (hδ : IsProximity δ) (hcl : ∀ A : Set X, proxClosure δ A = closure A)
    {F G : Set X} (hF : IsClosed F) (hG : IsClosed G) (hFG : Disjoint F G) : ¬ δ F G := by
  classical
  have hpt : ∀ x : X, ∃ V : Set X, IsOpen V ∧ ¬ δ G V ∧ (x ∈ F → x ∈ V) := by
    intro x
    by_cases hxF : x ∈ F
    · have hxG : x ∉ G := fun hxG => Set.disjoint_left.1 hFG hxF hxG
      have hnot : ¬ δ {x} G := by
        intro h
        have h' : x ∈ proxClosure δ G := h
        rw [hcl, hG.closure_eq] at h'
        exact hxG h'
      obtain ⟨P, Q, hP, hQ, hPQ⟩ := (hδ.remote_split_iff_strong {x} G).1 hnot
      refine ⟨(closure Q)ᶜ, isOpen_compl_iff.2 isClosed_closure, ?_, fun _ => ?_⟩
      · intro h
        exact hQ (hδ.mono_right h (Set.compl_subset_compl.2 subset_closure))
      · intro hxcl
        have h1 : x ∈ proxClosure δ Q := by rw [hcl]; exact hxcl
        have h2 : δ {x} Q := h1
        have hQP : Q ⊆ Pᶜ := fun y hyQ hyP =>
          Set.eq_empty_iff_forall_notMem.1 hPQ y ⟨hyP, hyQ⟩
        exact hP (hδ.mono_right h2 hQP)
    · refine ⟨∅, isOpen_empty, ?_, fun h => absurd h hxF⟩
      intro h
      exact hδ.empty_remote_left G (hδ.symm _ _ h)
  choose V hVo hVn hVx using hpt
  obtain ⟨t, ht⟩ := hF.isCompact.elim_finite_subcover V hVo
    (fun x hx => Set.mem_iUnion.2 ⟨x, hVx x hx⟩)
  have key : ∀ s : Finset X, ¬ δ G (⋃ i ∈ s, V i) := by
    intro s
    refine Finset.induction_on s ?_ ?_
    · intro h
      have e : (⋃ i ∈ (∅ : Finset X), V i) = ∅ := by simp
      rw [e] at h
      exact hδ.empty_remote_left G (hδ.symm _ _ h)
    · intro a s _ ih h
      rw [Finset.set_biUnion_insert] at h
      rcases (hδ.union_right G (V a) _).1 h with h1 | h2
      · exact hVn a h1
      · exact ih h2
  intro h
  exact key t (hδ.symm _ _ (hδ.mono_left h ht))

/-- Engelking 8.4.10. On a compact space `X`, the relation "`A` and `B` are close when their closures meet"
is a proximity on the set `X` that induces the given topology of `X`. -/
theorem isProximityOnSpace_closure_inter_nonempty {X : Type u} [TopologicalSpace X] (hX : IsCompactSpace X) :
    IsProximityOnSpace X (fun A B : Set X => (closure A ∩ closure B).Nonempty) := by
  have : T2Space X := (isCompactSpace_iff.1 hX).1
  have : CompactSpace X := (isCompactSpace_iff.1 hX).2
  refine ⟨closeRel_isProximity (X := X), fun G => ?_⟩
  rw [isOpen_proxTopology_iff (closeRel_isProximity (X := X)), proxClosure_closeRel,
    closure_eq_iff_isClosed, isClosed_compl_iff]

/-- Engelking 8.4.10. On a compact space `X`, every proximity on `X` that induces the given topology of `X`
is the relation "`A` and `B` are close when their closures meet". -/
theorem eq_closure_inter_nonempty_of_isProximityOnSpace {X : Type u} [TopologicalSpace X] (hX : IsCompactSpace X)
    {δ : Set X → Set X → Prop} (hδ : IsProximityOnSpace X δ) :
    δ = (fun A B : Set X => (closure A ∩ closure B).Nonempty) := by
  have : CompactSpace X := (isCompactSpace_iff.1 hX).2
  obtain ⟨hp, hopen⟩ := hδ
  have hcl := proxClosure_eq_closure_of_topology hp hopen
  funext A B
  show δ A B = (closure A ∩ closure B).Nonempty
  apply propext
  constructor
  · intro h
    by_contra hc
    have hd : Disjoint (closure A) (closure B) :=
      Set.disjoint_iff_inter_eq_empty.2 (Set.not_nonempty_iff_eq_empty.1 hc)
    exact remote_of_disjoint_closed hp hcl isClosed_closure isClosed_closure hd
      (hp.mono_right (hp.mono_left h subset_closure) subset_closure)
  · rintro ⟨x, hxA, hxB⟩
    have h1 : δ (closure A) (closure B) := hp.of_inter_nonempty ⟨x, hxA, hxB⟩
    by_contra hAB
    have h2 : ¬ δ B A := fun h => hAB (hp.symm _ _ h)
    have h3 := remote_proxClosure_of_remote hp A B h2
    rw [hcl] at h3
    have h4 : ¬ δ (closure A) B := fun h => h3 (hp.symm _ _ h)
    have h5 := remote_proxClosure_of_remote hp B (closure A) h4
    rw [hcl] at h5
    exact h5 h1

end Engelking
