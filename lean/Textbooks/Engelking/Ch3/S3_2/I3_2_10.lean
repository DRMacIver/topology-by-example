import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_15
import Engelking.Ch3.S3_2.I3_2_4
open Set Topology
open scoped Classical
namespace Engelking

universe u v

/-! Helper results for the Wallace theorem.

The finite case is proved by induction on a finset `F` of coordinates. The coordinates outside `F`
are assumed to be singletons. Splitting off one coordinate `a` uses the two-factor tube lemma
for `X a × (product)`, with the rest of the product replaced by a compact set in which the
coordinate `a` is pinned to a point. -/

private theorem wallace_aux {ι : Type u} {X : ι → Type v} [∀ s, TopologicalSpace (X s)]
    [Fintype ι] (F : Finset ι) :
    ∀ A : ∀ s, Set (X s), (∀ s, IsCompact (A s)) → (∀ s ∉ F, ∃ c, A s = {c}) →
      (pi univ A).Nonempty → ∀ W : Set (∀ s, X s), IsOpen W → pi univ A ⊆ W →
      ∃ U : ∀ s, Set (X s), (∀ s, IsOpen (U s)) ∧ pi univ A ⊆ pi univ U ∧ pi univ U ⊆ W := by
  classical
  refine Finset.induction_on F ?_ ?_
  · intro A _ hsing hne W hW hAW
    obtain ⟨x0, hx0⟩ := hne
    obtain ⟨u, hu, huW⟩ := (isOpen_pi_iff'.mp hW) x0 (hAW hx0)
    refine ⟨u, fun s => (hu s).1, ?_, huW⟩
    intro y hy
    rw [Set.mem_univ_pi] at hy hx0 ⊢
    intro s
    obtain ⟨c, hc⟩ := hsing s (Finset.notMem_empty s)
    have h1 : x0 s ∈ ({c} : Set (X s)) := hc ▸ hx0 s
    have h2 : y s ∈ ({c} : Set (X s)) := hc ▸ hy s
    rw [Set.mem_singleton_iff.mp h2, ← Set.mem_singleton_iff.mp h1]
    exact (hu s).2
  · intro a F ha ih A hA hsing hne W hW hAW
    obtain ⟨x0, hx0⟩ := hne
    have hx0A : ∀ s, x0 s ∈ A s := fun s => Set.mem_univ_pi.mp hx0 s
    obtain ⟨B, hBdef⟩ : ∃ B : ∀ s, Set (X s), B = Function.update A a {x0 a} := ⟨_, rfl⟩
    have hBa : B a = {x0 a} := by rw [hBdef, Function.update_self]
    have hBs : ∀ s, s ≠ a → B s = A s := fun s hs => by
      rw [hBdef, Function.update_of_ne hs]
    have hBc : ∀ s, IsCompact (B s) := by
      intro s
      by_cases hs : s = a
      · rw [hs, hBa]; exact isCompact_singleton
      · rw [hBs s hs]; exact hA s
    have hBsing : ∀ s ∉ F, ∃ c, B s = {c} := by
      intro s hs
      by_cases h : s = a
      · exact ⟨x0 s, by rw [h, hBa]⟩
      · obtain ⟨c, hc⟩ := hsing s (by simp [h, hs])
        exact ⟨c, by rw [hBs s h, hc]⟩
    have hx0B : x0 ∈ pi univ B := by
      rw [Set.mem_univ_pi]
      intro s
      by_cases h : s = a
      · rw [h, hBa]; exact Set.mem_singleton _
      · rw [hBs s h]; exact hx0A s
    have hψ : Continuous (fun p : X a × (∀ s, X s) => Function.update p.2 a p.1) :=
      continuous_snd.update a continuous_fst
    have hp : A a ×ˢ pi univ B ⊆
        (fun p : X a × (∀ s, X s) => Function.update p.2 a p.1) ⁻¹' W := by
      rintro ⟨z, y⟩ ⟨hz, hy⟩
      show Function.update y a z ∈ W
      apply hAW
      rw [Set.mem_univ_pi]
      intro s
      by_cases h : s = a
      · rw [h, Function.update_self]; exact hz
      · rw [Function.update_of_ne h]
        have := Set.mem_univ_pi.mp hy s
        rw [hBs s h] at this
        exact this
    obtain ⟨V1, V2, hV1, hV2, hAV1, hBV2, hV12⟩ :=
      generalized_tube_lemma (hA a) (isCompact_univ_pi hBc) (hW.preimage hψ) hp
    obtain ⟨U', hU'o, hBU', hU'V2⟩ := ih B hBc hBsing ⟨x0, hx0B⟩ V2 hV2 hBV2
    refine ⟨Function.update U' a V1, ?_, ?_, ?_⟩
    · intro s
      by_cases h : s = a
      · rw [h, Function.update_self]; exact hV1
      · rw [Function.update_of_ne h]; exact hU'o s
    · intro x hx
      rw [Set.mem_univ_pi] at hx ⊢
      intro s
      by_cases h : s = a
      · rw [h, Function.update_self]; exact hAV1 (hx a)
      · rw [Function.update_of_ne h]
        have hyB : Function.update x a (x0 a) ∈ pi univ B := by
          rw [Set.mem_univ_pi]
          intro t
          by_cases ht : t = a
          · rw [ht, Function.update_self, hBa]; exact Set.mem_singleton _
          · rw [Function.update_of_ne ht, hBs t ht]; exact hx t
        have := Set.mem_univ_pi.mp (hBU' hyB) s
        rwa [Function.update_of_ne h] at this
    · intro y hy
      rw [Set.mem_univ_pi] at hy
      have hyV1 : y a ∈ V1 := by
        have := hy a
        rwa [Function.update_self] at this
      have hy' : Function.update y a (x0 a) ∈ V2 := by
        apply hU'V2
        rw [Set.mem_univ_pi]
        intro t
        by_cases ht : t = a
        · rw [ht, Function.update_self]
          exact Set.mem_univ_pi.mp (hBU' hx0B) a
        · rw [Function.update_of_ne ht]
          have := hy t
          rwa [Function.update_of_ne ht] at this
      have hk : Function.update (Function.update y a (x0 a)) a (y a) ∈ W :=
        hV12 (Set.mk_mem_prod hyV1 hy')
      rwa [Function.update_idem, Function.update_eq_self] at hk

private theorem wallace_fin {ι : Type u} [Fintype ι] {X : ι → Type v}
    [∀ s, TopologicalSpace (X s)]
    (A : ∀ s, Set (X s)) (hA : ∀ s, IsCompact (A s)) (W : Set (∀ s, X s)) (hW : IsOpen W)
    (hAW : pi univ A ⊆ W) (hne : (pi univ A).Nonempty) :
    ∃ U : ∀ s, Set (X s), (∀ s, IsOpen (U s)) ∧ pi univ A ⊆ pi univ U ∧ pi univ U ⊆ W :=
  wallace_aux Finset.univ A hA (fun s hs => absurd (Finset.mem_univ s) hs) hne W hW hAW

/-- Extension of a point of the coordinates in `F` to a full point, using `x0` outside `F`. -/
private noncomputable def extF {S : Type u} {X : S → Type v} (F : Finset S) (x0 : ∀ s, X s)
    (z : ∀ t : F, X t.1) : ∀ s, X s :=
  fun s => if h : s ∈ F then z ⟨s, h⟩ else x0 s

private theorem continuous_extF {S : Type u} {X : S → Type v} [∀ s, TopologicalSpace (X s)]
    (F : Finset S) (x0 : ∀ s, X s) : Continuous (extF F x0) := by
  refine continuous_pi fun s => ?_
  by_cases h : s ∈ F
  · simp only [extF, h, ↓reduceDIte]
    exact continuous_apply _
  · simp only [extF, h, ↓reduceDIte]
    exact continuous_const

/-- Engelking 3.2.10 (Wallace's theorem). Let each `A s` be a compact subset of `X s`. If `W` is an
open subset of the product `∏ X s` containing `∏ A s`, then there are open sets `U s ⊆ X s` which
differ from the whole space for only finitely many indices, and which satisfy
`∏ A s ⊆ ∏ U s ⊆ W`. -/
theorem exists_open_pi_between_of_isCompact_of_isOpen_superset
    {S : Type u} {X : S → Type v} [∀ s, TopologicalSpace (X s)]
    (A : ∀ s, Set (X s)) (hA : ∀ s, IsCompact (A s))
    (W : Set (∀ s, X s)) (hW : IsOpen W) (hAW : Set.pi univ A ⊆ W) :
    ∃ U : ∀ s, Set (X s),
      (∀ s, IsOpen (U s)) ∧
      Set.Finite {s : S | U s ≠ univ} ∧
      Set.pi univ A ⊆ Set.pi univ U ∧
      Set.pi univ U ⊆ W := by
  by_cases hne : (pi univ A).Nonempty
  · obtain ⟨x0, hx0⟩ := hne
    have hx0A : ∀ s, x0 s ∈ A s := fun s => Set.mem_univ_pi.mp hx0 s
    -- Each point of `∏ A s` has a basic neighbourhood inside `W` depending on finitely many
    -- coordinates.
    have key : ∀ x : ↥(pi univ A), ∃ (I : Finset S) (u : ∀ s, Set (X s)),
        (∀ s ∈ I, IsOpen (u s) ∧ x.1 s ∈ u s) ∧
          ∀ y : (∀ s, X s), (∀ s ∈ I, y s ∈ u s) → y ∈ W := by
      rintro ⟨x, hx⟩
      obtain ⟨I, u, hIu, hsub⟩ := (isOpen_pi_iff.mp hW) x (hAW hx)
      exact ⟨I, u, hIu, fun y hy =>
        hsub (Set.mem_pi.mpr fun s hs => hy s (Finset.mem_coe.mp hs))⟩
    choose I u hIu hsub using key
    obtain ⟨O, hO⟩ : ∃ O : ↥(pi univ A) → Set (∀ s, X s),
        ∀ x y, y ∈ O x ↔ ∀ s ∈ I x, y s ∈ u x s :=
      ⟨fun x => {y | ∀ s ∈ I x, y s ∈ u x s}, fun x y => Iff.rfl⟩
    have hOo : ∀ x, IsOpen (O x) := by
      intro x
      have hEq : O x = ⋂ s ∈ I x, (fun y : (∀ s, X s) => y s) ⁻¹' u x s := by
        ext y
        simp only [Set.mem_iInter, Set.mem_preimage, hO]
      rw [hEq]
      exact isOpen_biInter_finset fun s hs => (hIu x s hs).1.preimage (continuous_apply s)
    have hcov : pi univ A ⊆ ⋃ x, O x := by
      intro y hy
      exact Set.mem_iUnion.mpr ⟨⟨y, hy⟩, (hO _ _).mpr fun s hs => (hIu ⟨y, hy⟩ s hs).2⟩
    obtain ⟨t, ht⟩ := (isCompact_univ_pi hA).elim_finite_subcover O hOo hcov
    obtain ⟨F, hF⟩ : ∃ F : Finset S, F = t.biUnion I := ⟨_, rfl⟩
    obtain ⟨G, hG⟩ : ∃ G : Set (∀ s, X s), G = ⋃ x ∈ t, O x := ⟨_, rfl⟩
    have hAG : pi univ A ⊆ G := by rw [hG]; exact ht
    have hGo : IsOpen G := by
      rw [hG]; exact isOpen_iUnion fun x => isOpen_iUnion fun _ => hOo x
    have hGW : G ⊆ W := by
      rw [hG]
      exact Set.iUnion₂_subset fun x _ y hy => hsub x y ((hO x y).mp hy)
    -- `G` only depends on coordinates in `F`.
    have hcyl : ∀ y y' : (∀ s, X s), (∀ s ∈ F, y s = y' s) → y ∈ G → y' ∈ G := by
      intro y y' hyy hy
      rw [hG] at hy ⊢
      obtain ⟨x, hx, hyx⟩ := Set.mem_iUnion₂.mp hy
      refine Set.mem_iUnion₂.mpr ⟨x, hx, (hO x y').mpr fun s hs => ?_⟩
      have hsF : s ∈ F := by
        rw [hF]; exact Finset.subset_biUnion_of_mem I hx hs
      rw [← hyy s hsF]
      exact (hO x y).mp hyx s hs
    have hWF : IsOpen (extF F x0 ⁻¹' G) := hGo.preimage (continuous_extF F x0)
    have hsubF : pi univ (fun s : ↥F => A s.1) ⊆ extF F x0 ⁻¹' G := by
      intro z hz
      show extF F x0 z ∈ G
      apply hAG
      rw [Set.mem_univ_pi]
      intro s
      dsimp only [extF]
      by_cases h : s ∈ F
      · rw [dite_eq_left h]; exact Set.mem_univ_pi.mp hz ⟨s, h⟩
      · rw [dite_eq_right h]; exact hx0A s
    -- Finite case on the coordinates in `F`.
    obtain ⟨UF, hUFo, hAUF, hUFW⟩ :=
      wallace_fin (ι := ↥F) (X := fun s : ↥F => X s.1) (fun s : ↥F => A s.1)
        (fun s => hA s.1) (extF F x0 ⁻¹' G) hWF hsubF
        ⟨fun s => x0 s.1, Set.mem_univ_pi.mpr fun s => hx0A s.1⟩
    refine ⟨fun s => if h : s ∈ F then UF ⟨s, h⟩ else Set.univ, ?_, ?_, ?_, ?_⟩
    · intro s
      dsimp only
      by_cases h : s ∈ F
      · rw [dite_eq_left h]; exact hUFo _
      · rw [dite_eq_right h]; exact isOpen_univ
    · refine (Finset.finite_toSet F).subset ?_
      intro s hs
      rw [Finset.mem_coe]
      by_contra h
      dsimp only at hs
      exact hs (dite_eq_right h)
    · intro x hx
      rw [Set.mem_univ_pi] at hx ⊢
      intro s
      by_cases h : s ∈ F
      · rw [dite_eq_left h]
        have hz : (fun t : ↥F => x t.1) ∈ pi univ (fun t : ↥F => A t.1) :=
          Set.mem_univ_pi.mpr fun t => hx t.1
        exact Set.mem_univ_pi.mp (hAUF hz) ⟨s, h⟩
      · rw [dite_eq_right h]; exact Set.mem_univ _
    · intro y hy
      rw [Set.mem_univ_pi] at hy
      have hz : (fun t : ↥F => y t.1) ∈ pi univ UF := by
        rw [Set.mem_univ_pi]
        intro t
        have h1 := hy t.1
        rw [dite_eq_left t.2] at h1
        exact h1
      have hG' : extF F x0 (fun t : ↥F => y t.1) ∈ G := hUFW hz
      have hyG : y ∈ G := hcyl (extF F x0 (fun t : ↥F => y t.1)) y (fun s hs => by
          dsimp only [extF]
          rw [dite_eq_left hs]) hG'
      exact hGW hyG
  · -- The product of the `A s` is empty, so some `A s0` is empty and `U s0 = ∅` works.
    have hempty : pi univ A = ∅ := Set.not_nonempty_iff_eq_empty.mp hne
    obtain ⟨s0, -⟩ := Set.pi_eq_empty_iff.mp hempty
    refine ⟨Function.update (fun s => (univ : Set (X s))) s0 ∅, ?_, ?_, ?_, ?_⟩
    · intro s
      rcases eq_or_ne s s0 with h | h
      · rw [h, Function.update_self]; exact isOpen_empty
      · rw [Function.update_of_ne h]; exact isOpen_univ
    · refine (Set.finite_singleton s0).subset ?_
      intro s hs
      rcases eq_or_ne s s0 with h | h
      · exact Set.mem_singleton_iff.mpr h
      · exact (hs (by rw [Function.update_of_ne h])).elim
    · rw [hempty]; exact Set.empty_subset _
    · intro y hy
      rw [Set.mem_univ_pi] at hy
      have := hy s0
      rw [Function.update_self] at this
      simp at this

end Engelking
