import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Closure is idempotent for the closure operator (4) of a proximity: if `y` is close to the closure
of `A`, then `y` is already close to `A`. Otherwise (P5) splits `{y}` and `A` into `C`, `D` covering `X`;
points of the closure of `A` avoid `D`, so they lie in `C`, which contradicts `{y}` being remote from `C`. -/
private lemma proxClosure_idem_regular {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ)
    (A : Set X) : proxClosure δ (proxClosure δ A) = proxClosure δ A := by
  refine Set.Subset.antisymm ?_ (subset_proxClosure hδ _)
  intro y hy
  have hy' : δ {y} (proxClosure δ A) := hy
  by_contra hyA
  have hyA' : ¬ δ {y} A := hyA
  obtain ⟨C, D, hC, hD, hCD⟩ := hδ.remote_split {y} A hyA'
  apply hC
  refine hδ.mono_right hy' ?_
  intro z hz
  have hz' : δ {z} A := hz
  by_contra hzC
  have hzD : z ∈ D := by
    have hmem : z ∈ C ∪ D := by rw [hCD]; exact mem_univ z
    rcases hmem with h | h
    · exact absurd h hzC
    · exact h
  apply hD
  exact hδ.mono_right (hδ.symm _ _ hz') (singleton_subset_iff.2 hzD)

/-- In a proximity every point is close to the whole space: `{y} δ {y}` by (P3), and `{y} ∪ {y}ᶜ = X`
together with (P2). -/
private lemma delta_singleton_univ_regular {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ)
    (y : X) : δ {y} univ := by
  have h0 : δ {y} ({y} ∪ {y}ᶜ) :=
    (hδ.union_right _ _ _).2 (Or.inl ((hδ.singleton y y).2 rfl))
  rwa [Set.union_compl_self] at h0

/-- The complement of the closure of any set is open in the topology induced by a proximity. -/
private lemma isOpen_compl_proxClosure_regular {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ)
    (A : Set X) : @IsOpen X (proxTopology hδ) (proxClosure δ A)ᶜ :=
  (isOpen_proxTopology_iff hδ).2 (by rw [compl_compl, proxClosure_idem_regular hδ])

/-- Engelking 8.4.D.regular. The topology induced by a proximity `δ` on a set `X` makes `X` a regular
space (in the book's sense, which includes `T₁`). -/
theorem isRegularSpace_proxTopology {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) :
    @IsRegularSpace X (proxTopology hδ) := by
  unfold IsRegularSpace
  refine ⟨proxTopology_t1 hδ, fun x F hF hx => ?_⟩
  rw [isClosed_proxTopology_iff hδ] at hF
  have hxF : ¬ δ {x} F := by
    intro h
    apply hx
    have h2 : x ∈ proxClosure δ F := h
    rwa [hF] at h2
  obtain ⟨C, D, hC, hD, hCD⟩ := hδ.remote_split {x} F hxF
  refine ⟨(proxClosure δ C)ᶜ, (proxClosure δ D)ᶜ, isOpen_compl_proxClosure_regular hδ C,
    isOpen_compl_proxClosure_regular hδ D, ?_, ?_, ?_⟩
  · show x ∉ proxClosure δ C
    exact hC
  · intro y hy hyD
    have hyD' : δ {y} D := hyD
    exact hD (hδ.mono_left hyD' (singleton_subset_iff.2 hy))
  · rw [Set.eq_empty_iff_forall_notMem]
    rintro y ⟨h1, h2⟩
    have hyCD : δ {y} (C ∪ D) := by
      rw [hCD]
      exact delta_singleton_univ_regular hδ y
    rcases (hδ.union_right {y} C D).1 hyCD with h | h
    · exact h1 h
    · exact h2 h

end Engelking
