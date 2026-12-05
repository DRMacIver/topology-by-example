import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_3.I5_3_5
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.3.6. Let `f : X → Y` be a closed mapping of a weakly paracompact space `X` onto a space `Y`.
If an open cover `{U_s}_{s ∈ S}` of `Y` is a countable union of point-finite subfamilies (the subfamilies
being given by index sets `F i ⊆ S`, with every index lying in some `F i`), then it has a point-finite open
refinement. The cover and the refinement are indexed families (decision D1), and the refinement is indexed by a
type in `Type u` (decision D6). -/
theorem exists_pointFinite_openRefinement_of_isClosedMapping_surjective_of_isWeaklyParacompact
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsWeaklyParacompact X) (f : X → Y) (hf : IsClosedMapping f) (hsurj : Function.Surjective f)
    {S : Type u} (U : S → Set Y) (hU : IsOpenCover U)
    (hrep : ∃ F : ℕ → Set S, (∀ i, PointFinite (fun s : F i => U s)) ∧ ⋃ i, F i = univ) :
    ∃ (T : Type u) (B : T → Set Y), IsOpenCover B ∧ IsRefinement B U ∧ PointFinite B := by
  classical
  obtain ⟨F, hFpf, hFcov⟩ := hrep
  -- `Ui i` is the union of the members of the i-th point-finite subfamily.
  obtain ⟨Ui, hUi⟩ : ∃ Ui : ℕ → Set Y, ∀ i, Ui i = ⋃ s ∈ F i, U s := ⟨_, fun i => rfl⟩
  have hUopen : ∀ i, IsOpen (Ui i) := fun i => by
    rw [hUi i]
    exact isOpen_biUnion fun s _ => hU.2 s
  have hUcov : ⋃ i, Ui i = univ := by
    refine Set.eq_univ_of_forall fun y => ?_
    have hc : ⋃ s, U s = univ := hU.1
    have hy : y ∈ ⋃ s, U s := by rw [hc]; exact Set.mem_univ y
    obtain ⟨s, hs⟩ := Set.mem_iUnion.1 hy
    have hc' : ⋃ i, F i = univ := hFcov
    have hs' : s ∈ ⋃ i, F i := by rw [hc']; exact Set.mem_univ s
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hs'
    exact Set.mem_iUnion.2 ⟨i, by rw [hUi i]; exact Set.mem_iUnion₂.2 ⟨s, hi, hs⟩⟩
  -- The open cover `{f⁻¹(Ui)}` of `X` is shrunk to a point-finite open cover `V`.
  have hXc : ⋃ i, f ⁻¹' Ui i = univ := by
    refine Set.eq_univ_of_forall fun x => ?_
    have hy : f x ∈ ⋃ i, Ui i := by rw [hUcov]; exact Set.mem_univ _
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hy
    exact Set.mem_iUnion.2 ⟨i, hi⟩
  have hXcov : IsOpenCover (fun i => f ⁻¹' Ui i) := ⟨hXc, fun i => (hUopen i).preimage hf.1⟩
  obtain ⟨V, hVc, hVpf, hVsub⟩ :=
    exists_pointFinite_openCover_subset_of_isWeaklyParacompact hX (fun i => f ⁻¹' Ui i) hXcov
  have hVcov : ⋃ i, V i = univ := hVc.1
  -- The closed sets `E k = X \ ⋃_{i ≥ k} V i`, increasing in `k`, covering `X`.
  obtain ⟨E, hEmem⟩ : ∃ E : ℕ → Set X, ∀ (k : ℕ) (x : X), x ∈ E k ↔ ∀ i, k ≤ i → x ∉ V i :=
    ⟨fun k => {x | ∀ i, k ≤ i → x ∉ V i}, fun k x => Iff.rfl⟩
  have hEc : ∀ k, IsClosed (E k) := by
    intro k
    have : E k = ⋂ i, ⋂ (_ : k ≤ i), (V i)ᶜ := by
      ext x
      rw [hEmem]
      simp
    rw [this]
    exact isClosed_iInter fun i => isClosed_iInter fun _ => (hVc.2 i).isClosed_compl
  have hEmono : ∀ k k' : ℕ, k ≤ k' → E k ⊆ E k' := by
    intro k k' hkk' x hx
    exact (hEmem k' x).2 fun i hi => (hEmem k x).1 hx i (le_trans hkk' hi)
  have hEcover : ∀ x : X, ∃ k, x ∈ E k := by
    intro x
    obtain ⟨b, hb⟩ := (hVpf x).bddAbove
    refine ⟨b + 1, (hEmem (b + 1) x).2 fun i hi hxi => ?_⟩
    have : i ≤ b := hb hxi
    omega
  -- `f(E k) ⊆ ⋃_{i<k} Ui i`.
  have hfE : ∀ (k : ℕ) (x : X), x ∈ E k → ∃ j, j < k ∧ f x ∈ Ui j := by
    intro k x hx
    have hxV : x ∈ ⋃ i, V i := by rw [hVcov]; exact Set.mem_univ x
    obtain ⟨j, hj⟩ := Set.mem_iUnion.1 hxV
    refine ⟨j, ?_, hVsub j hj⟩
    by_contra hkj
    exact ((hEmem k x).1 hx) j (by omega) hj
  refine ⟨{p : S × ℕ // p.1 ∈ F p.2}, fun p => U p.1.1 \ f '' E p.1.2, ⟨?_, ?_⟩, ?_, ?_⟩
  · -- covering: for `y`, take the least `i` with `y ∈ Ui i`.
    refine Set.eq_univ_of_forall fun y => ?_
    have hex : ∃ i, y ∈ Ui i := by
      have hy : y ∈ ⋃ i, Ui i := by rw [hUcov]; exact Set.mem_univ y
      exact Set.mem_iUnion.1 hy
    have hi := Nat.find_spec hex
    have hmin : ∀ j, j < Nat.find hex → y ∉ Ui j := fun j hj => Nat.find_min hex hj
    have hnot : y ∉ f '' E (Nat.find hex) := by
      rintro ⟨x, hx, rfl⟩
      obtain ⟨j, hj, hfj⟩ := hfE _ x hx
      exact hmin j hj hfj
    rw [hUi (Nat.find hex)] at hi
    obtain ⟨s, hs, hys⟩ := Set.mem_iUnion₂.1 hi
    exact Set.mem_iUnion.2 ⟨⟨(s, Nat.find hex), hs⟩, Set.mem_sdiff_of_mem hys hnot⟩
  · intro p
    exact (hU.2 p.1.1).sdiff (hf.2 _ (hEc p.1.2))
  · intro p
    exact ⟨p.1.1, Set.sdiff_subset⟩
  · -- point-finiteness: `y = f x` with `x ∈ E k`; only indices below `k` can contain `y`.
    intro y
    obtain ⟨x, rfl⟩ := hsurj y
    obtain ⟨k, hk⟩ := hEcover x
    have hfin : (⋃ i ∈ Set.Iio k,
        (fun s : S => (s, i)) '' (Subtype.val '' {s : F i | f x ∈ U s})).Finite :=
      Set.Finite.biUnion (Set.finite_Iio k) fun i _ =>
        ((hFpf i (f x)).image Subtype.val).image (fun s : S => (s, i))
    refine Set.Finite.of_finite_image (f := Subtype.val) (hfin.subset ?_)
      (fun a _ b _ h => Subtype.val_injective h)
    rintro q ⟨⟨⟨s, i⟩, hsF⟩, hp, rfl⟩
    obtain ⟨hpU, hpE⟩ := (Set.mem_sdiff _).1 hp
    have hik : i < k := by
      by_contra hik
      exact hpE ⟨x, hEmono k i (by omega) hk, rfl⟩
    exact Set.mem_iUnion₂.2 ⟨i, hik, ⟨s, ⟨⟨s, hsF⟩, hpU, rfl⟩, rfl⟩⟩

end Engelking
