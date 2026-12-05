import Engelking.Glossary.Ch4
import Engelking.Ch1.S1_1.I1_1_11
import Engelking.Ch1.S1_5.I1_5_15
open Set Topology
namespace Engelking

universe u

/-- A subfamily of a locally finite family (termwise smaller sets) is locally finite. -/
private theorem lf_of_subfamily {X : Type u} [TopologicalSpace X] {S : Type*} {A B : S → Set X}
    (hA : LocallyFiniteFamily A) (hBA : ∀ s, B s ⊆ A s) : LocallyFiniteFamily B := by
  intro x
  obtain ⟨U, hU, hfin⟩ := hA x
  refine ⟨U, hU, hfin.subset ?_⟩
  rintro s ⟨y, hyU, hys⟩
  exact ⟨y, hyU, hBA s hys⟩

/-- Key step: in a regular space with a base `B = ⋃ₙ F n` (each `F n` locally finite), every open
set `W` is a union of a sequence of open sets whose closures lie in `W`. -/
private theorem exists_open_decomp {X : Type u} [TopologicalSpace X] {B : Set (Set X)}
    (hreg : IsRegularSpace X) (hB : IsBase B) {F : ℕ → Set (Set X)}
    (hF : ∀ n, LocallyFiniteSet (F n)) (hBeq : B = ⋃ n, F n) (W : Set X) (hW : IsOpen W) :
    ∃ W' : ℕ → Set X, (∀ n, IsOpen (W' n)) ∧ W = ⋃ n, W' n ∧ ∀ n, closure (W' n) ⊆ W := by
  classical
  obtain ⟨hBopen, hBsplit⟩ := hB
  obtain ⟨-, hsep⟩ := hreg
  -- Every point of `W` lies in a basic set from some `F n` whose closure is inside `W`.
  have hcov : ∀ x ∈ W, ∃ n, ∃ V ∈ F n, x ∈ V ∧ closure V ⊆ W := by
    intro x hx
    obtain ⟨U₁, U₂, hU₁, hU₂, hxU₁, hWU₂, hdisj⟩ :=
      hsep x Wᶜ hW.isClosed_compl (fun h => h hx)
    have hd : Disjoint U₁ U₂ := Set.disjoint_iff_inter_eq_empty.2 hdisj
    have hcl : closure U₁ ⊆ W := by
      have h1 : closure U₁ ⊆ U₂ᶜ :=
        closure_minimal (fun y hy hy2 => Set.disjoint_left.1 hd hy hy2) hU₂.isClosed_compl
      have h2 : U₂ᶜ ⊆ W := fun y hy => by
        by_contra hyW
        exact hy (hWU₂ hyW)
      exact h1.trans h2
    obtain ⟨A, hAB, hUA⟩ := hBsplit U₁ hU₁ ⟨x, hxU₁⟩
    have hxA : x ∈ ⋃₀ A := by
      rw [← hUA]
      exact hxU₁
    obtain ⟨V, hVA, hxV⟩ := Set.mem_sUnion.1 hxA
    have hVU₁ : V ⊆ U₁ := by
      rw [hUA]
      exact Set.subset_sUnion_of_mem hVA
    have hVB : V ∈ B := hAB hVA
    rw [hBeq] at hVB
    obtain ⟨n, hn⟩ := Set.mem_iUnion.1 hVB
    exact ⟨n, V, hn, hxV, (closure_mono hVU₁).trans hcl⟩
  refine ⟨fun n => ⋃ s : F n, (if closure (s : Set X) ⊆ W then (s : Set X) else ∅), ?_, ?_, ?_⟩
  · -- Each `W' n` is open: it is a union of members of the base (or empty sets).
    intro n
    refine isOpen_iUnion fun s => ?_
    have hsB : (s : Set X) ∈ B := by
      rw [hBeq]
      exact Set.mem_iUnion.2 ⟨n, s.2⟩
    split_ifs
    · exact hBopen _ hsB
    · exact isOpen_empty
  · -- The union of the `W' n` is `W`.
    apply Set.Subset.antisymm
    · intro x hx
      obtain ⟨n, V, hVn, hxV, hcl⟩ := hcov x hx
      refine Set.mem_iUnion.2 ⟨n, Set.mem_iUnion.2 ⟨⟨V, hVn⟩, ?_⟩⟩
      simp [hcl, hxV]
    · intro x hx
      obtain ⟨n, hxn⟩ := Set.mem_iUnion.1 hx
      obtain ⟨s, hs⟩ := Set.mem_iUnion.1 hxn
      split_ifs at hs with hcl
      · exact hcl (subset_closure hs)
      · simp at hs
  · -- Closures: by local finiteness (1.1.11) the closure of the union is the union of closures.
    intro n
    dsimp only
    have hloc : LocallyFiniteFamily
        (fun s : F n => if closure (s : Set X) ⊆ W then (s : Set X) else ∅) :=
      lf_of_subfamily (hF n) fun s => by
        split_ifs
        · exact subset_rfl
        · exact Set.empty_subset _
    refine (closure_iUnion_eq_iUnion_closure_of_locallyFiniteFamily _ hloc).subset.trans ?_
    refine Set.iUnion_subset fun s => ?_
    split_ifs with h
    · exact h
    · simp

/-- Engelking 4.4.5. A regular space that has a base which is σ-locally finite is perfectly normal. -/
theorem isPerfectlyNormal_of_isRegularSpace_of_exists_isBase_isSigmaLocallyFiniteSet
    {X : Type u} [TopologicalSpace X] (hreg : IsRegularSpace X)
    (hbase : ∃ B : Set (Set X), IsBase B ∧ IsSigmaLocallyFiniteSet B) :
    IsPerfectlyNormal X := by
  obtain ⟨B, hB, F, hF, hBeq⟩ := hbase
  have hT1 : T1Space X := by
    obtain ⟨h1, -⟩ := hreg
    exact h1
  unfold IsPerfectlyNormal
  refine ⟨isNormalSpace_of_forall_exists_seq_closure_subset hT1 ?_, ?_⟩
  · intro K W _ hW hKW
    obtain ⟨W', hW'o, hWeq, hW'c⟩ := exists_open_decomp hreg hB hF hBeq W hW
    exact ⟨W', hW'o, by rw [← hWeq]; exact hKW, hW'c⟩
  · intro K hK
    obtain ⟨W', -, hWeq, hW'c⟩ := exists_open_decomp hreg hB hF hBeq Kᶜ hK.isOpen_compl
    have hset : K = ⋂ n, (closure (W' n))ᶜ := by
      ext x
      simp only [Set.mem_iInter, Set.mem_compl_iff]
      constructor
      · intro hx n hcl
        exact (hW'c n hcl) hx
      · intro hx
        by_contra hxK
        have hxW : x ∈ Kᶜ := hxK
        rw [hWeq] at hxW
        obtain ⟨n, hn⟩ := Set.mem_iUnion.1 hxW
        exact hx n (subset_closure hn)
    rw [hset]
    exact IsGδ.iInter_of_isOpen fun n => isClosed_closure.isOpen_compl

end Engelking
