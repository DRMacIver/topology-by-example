import Engelking.Glossary.Ch3
open Set Topology Filter
namespace Engelking

universe u

/-- A space is sequentially compact as soon as every sequence has a convergent subsequence. -/
private lemma seqCompactSpace_of_subseq {Y : Type*} [TopologicalSpace Y]
    (h : ∀ x : ℕ → Y, ∃ a : Y, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (x ∘ φ) atTop (𝓝 a)) :
    SeqCompactSpace Y :=
  ⟨fun x _ => by
    obtain ⟨a, φ, hφ, ht⟩ := h x
    exact ⟨a, mem_univ _, φ, hφ, ht⟩⟩

/-- Transport of a sigma point along an equality of indices. -/
private lemma sigma_mk_cast_eq {S : Type u} {X : S → Type u} {t s : S} (h : t = s) (y : X t) :
    (⟨s, h ▸ y⟩ : Σ s, X s) = ⟨t, y⟩ := by
  subst h
  rfl

/-- Engelking 3.10.34. A topological sum of a family of nonempty spaces is sequentially compact
exactly when every summand is sequentially compact and the index set is finite. -/
theorem isSequentiallyCompactSpace_sigma_iff {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (hne : ∀ s, Nonempty (X s)) :
    IsSequentiallyCompactSpace (Σ s, X s) ↔
      (∀ s, IsSequentiallyCompactSpace (X s)) ∧ Finite S := by
  simp only [isSequentiallyCompactSpace_iff]
  constructor
  · rintro ⟨hT2, hSC⟩
    have : T2Space (Σ s, X s) := hT2
    have hsum : ∀ s, T2Space (X s) ∧ SeqCompactSpace (X s) := by
      intro s
      refine ⟨(Topology.IsEmbedding.sigmaMk (i := s)).t2Space, ?_⟩
      refine seqCompactSpace_of_subseq fun x => ?_
      obtain ⟨a, φ, hφ, ht⟩ := SeqCompactSpace.tendsto_subseq (X := Σ s, X s)
        (fun n => (⟨s, x n⟩ : Σ s, X s))
      have ha : a ∈ Set.range (Sigma.mk s : X s → Σ s, X s) :=
        (isClosed_range_sigmaMk (i := s)).mem_of_tendsto ht
          (Eventually.of_forall fun n => Set.mem_range_self (x (φ n)))
      obtain ⟨y, rfl⟩ := ha
      exact ⟨y, φ, hφ, (Topology.IsEmbedding.sigmaMk (i := s)).tendsto_nhds_iff.mpr ht⟩
    refine ⟨fun s => ⟨(hsum s).1, (hsum s).2⟩, ?_⟩
    by_contra hS
    rw [not_finite_iff_infinite] at hS
    let e : ℕ ↪ S := Infinite.natEmbedding S
    let x : ℕ → Σ s, X s := fun n => ⟨e n, (hne (e n)).some⟩
    obtain ⟨a, φ, hφ, ht⟩ := SeqCompactSpace.tendsto_subseq (X := Σ s, X s) x
    have hopen : IsOpen (Set.range (Sigma.mk a.1 : X a.1 → Σ s, X s)) :=
      isOpen_range_sigmaMk (i := a.1)
    have hev : ∀ᶠ n in atTop, x (φ n) ∈ Set.range (Sigma.mk a.1 : X a.1 → Σ s, X s) :=
      ht.eventually (hopen.mem_nhds ⟨a.2, rfl⟩)
    obtain ⟨N, hN⟩ := eventually_atTop.mp hev
    obtain ⟨y0, hy0⟩ := hN N le_rfl
    obtain ⟨y1, hy1⟩ := hN (N + 1) (Nat.le_succ N)
    have h0 : e (φ N) = a.1 := (congrArg Sigma.fst hy0).symm
    have h1 : e (φ (N + 1)) = a.1 := (congrArg Sigma.fst hy1).symm
    have hinj : φ N = φ (N + 1) := e.injective (h0.trans h1.symm)
    have := hφ.injective hinj
    omega
  · rintro ⟨hs, hfin⟩
    have hT2 : ∀ s, T2Space (X s) := fun s => (hs s).1
    have hSC : ∀ s, SeqCompactSpace (X s) := fun s => (hs s).2
    have : ∀ s, T2Space (X s) := hT2
    refine ⟨inferInstance, seqCompactSpace_of_subseq fun f => ?_⟩
    obtain ⟨s, hfib⟩ := Finite.exists_infinite_fiber (fun n => (f n).1)
    let p : ℕ → Prop := fun n => (f n).1 = s
    have hp : (Set.ofPred p).Infinite := Set.infinite_coe_iff.mp hfib
    have hmem : ∀ n, (f (Nat.nth p n)).1 = s := fun n => Nat.nth_mem_of_infinite hp n
    have hfe : ∀ n, ∃ y : X s, f (Nat.nth p n) = ⟨s, y⟩ := fun n =>
      ⟨_, (sigma_mk_cast_eq (hmem n) (f (Nat.nth p n)).2).symm⟩
    choose v hv using hfe
    have := hSC s
    obtain ⟨a, ψ, hψ, ht⟩ := SeqCompactSpace.tendsto_subseq (X := X s) v
    refine ⟨⟨s, a⟩, Nat.nth p ∘ ψ, (Nat.nth_strictMono hp).comp hψ, ?_⟩
    have key : Tendsto (fun n => (⟨s, v (ψ n)⟩ : Σ s, X s)) atTop (𝓝 ⟨s, a⟩) :=
      ((continuous_sigmaMk (i := s)).tendsto a).comp ht
    exact key.congr fun n => (hv (ψ n)).symm

end Engelking
