import Engelking.Glossary.Ch5
import Engelking.Ch4.S4_4.I4_4_7
import Engelking.Ch5.S5_1.I5_1_11
import Engelking.Ch5.S5_1.I5_1_17
open Set Topology
namespace Engelking

universe u

/-- Two disjoint closed sets form a discrete family when indexed by `ULift Bool`. -/
private theorem discrete_pair_bing {X : Type u} [TopologicalSpace X] {A B : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    DiscreteFamily (fun b : ULift.{u} Bool => if b.down then A else B) := by
  intro x
  by_cases hx : x ∈ B
  · refine ⟨Aᶜ, ⟨hA.isOpen_compl, Set.disjoint_right.1 hAB hx⟩, ?_⟩
    intro b hb b' hb'
    have hb0 : b.down = false := by
      obtain ⟨y, hy1, hy2⟩ := hb
      cases hbd : b.down
      · rfl
      · simp only [hbd, ↓reduceIte] at hy2
        exact absurd hy2 hy1
    have hb0' : b'.down = false := by
      obtain ⟨y, hy1, hy2⟩ := hb'
      cases hbd : b'.down
      · rfl
      · simp only [hbd, ↓reduceIte] at hy2
        exact absurd hy2 hy1
    exact ULift.ext (hb0.trans hb0'.symm)
  · refine ⟨Bᶜ, ⟨hB.isOpen_compl, hx⟩, ?_⟩
    intro b hb b' hb'
    have hb0 : b.down = true := by
      obtain ⟨y, hy1, hy2⟩ := hb
      cases hbd : b.down
      · simp only [hbd] at hy2
        exact absurd hy2 hy1
      · rfl
    have hb0' : b'.down = true := by
      obtain ⟨y, hy1, hy2⟩ := hb'
      cases hbd : b'.down
      · simp only [hbd] at hy2
        exact absurd hy2 hy1
      · rfl
    exact ULift.ext (hb0.trans hb0'.symm)

/-- Two distinct members of a discrete family are disjoint. -/
private theorem disjoint_of_discrete {X : Type u} [TopologicalSpace X] {S : Type u} {V : S → Set X}
    (hV : DiscreteFamily V) {a b : S} (hab : a ≠ b) : Disjoint (V a) (V b) := by
  rw [Set.disjoint_left]
  intro y hya hyb
  obtain ⟨N, ⟨hNo, hyN⟩, hsub⟩ := hV y
  have h1 : a ∈ {s | (N ∩ V s).Nonempty} := ⟨y, hyN, hya⟩
  have h2 : b ∈ {s | (N ∩ V s).Nonempty} := ⟨y, hyN, hyb⟩
  exact hab (hsub h1 h2)

/-- A discrete family of subsets indexed by a set of sets is locally finite as a set family. -/
private theorem locallyFiniteSet_range_of_discrete {X : Type u} [TopologicalSpace X] {S : Type u}
    {g : S → Set X} (hg : DiscreteFamily g) : LocallyFiniteSet (Set.range g) := by
  unfold LocallyFiniteSet LocallyFiniteFamily
  intro x
  obtain ⟨N, hN, hsub⟩ := hg x
  refine ⟨N, hN, Set.Subsingleton.finite ?_⟩
  rintro ⟨A, t, rfl⟩ ha ⟨A', t', rfl⟩ ha'
  have h1 : t ∈ {s | (N ∩ g s).Nonempty} := ha
  have h2 : t' ∈ {s | (N ∩ g s).Nonempty} := ha'
  have : t = t' := hsub h1 h2
  subst this
  rfl

/-- The star of a set with respect to a family of open sets is open. -/
private theorem isOpen_starOfSetSet' {X : Type u} [TopologicalSpace X] {𝓦 : Set (Set X)}
    (h𝓦 : ∀ A ∈ 𝓦, IsOpen A) (M : Set X) : IsOpen (starOfSetSet 𝓦 M) := by
  unfold starOfSetSet starOfSet
  exact isOpen_iUnion fun A => isOpen_iUnion fun _ => h𝓦 A.1 A.2

/-- The set `F_{t,i}` of the book's proof of 5.4.1, relative to a well-order `r`:
points outside the star of `X \ U_t` and outside the earlier sets `U_{t'}`. -/
private def bingF {X : Type u} [TopologicalSpace X] {S : Type u} (r : S → S → Prop)
    (U : S → Set X) (W : Set (Set X)) (t : S) : Set X :=
  (starOfSetSet W ((U t)ᶜ) ∪ ⋃ (t' : S) (_ : r t' t), U t')ᶜ

/-- The book's first part: for a collectionwise normal space with a development `W`, every open cover
has an open σ-locally finite refinement. -/
private theorem exists_sigma_refinement {X : Type u} [TopologicalSpace X]
    (hCN : ∀ (S : Type u) (F : S → Set X), (∀ s, IsClosed (F s)) → DiscreteFamily F →
      ∃ V : S → Set X, (∀ s, IsOpen (V s)) ∧ (∀ s, F s ⊆ V s) ∧ DiscreteFamily V)
    {W : ℕ → Set (Set X)} (hWc : ∀ i, IsOpenCoverSet (W i))
    (hSt : ∀ (x : X) (U : Set X), IsNbhd x U → ∃ i, starOfPointSet (W i) x ⊆ U)
    (𝒰 : Set (Set X)) (h𝒰 : IsOpenCoverSet 𝒰) :
    ∃ 𝓑 : ℕ → Set (Set X), (∀ n, LocallyFiniteSet (𝓑 n)) ∧
      (∀ n, ∀ B ∈ 𝓑 n, IsOpen B ∧ ∃ A ∈ 𝒰, B ⊆ A) ∧ ∀ x : X, ∃ n, ∃ B ∈ 𝓑 n, x ∈ B := by
  have hcovU : ⋃₀ 𝒰 = univ := h𝒰.1
  have hcovW : ∀ i, ⋃₀ W i = univ := fun i => (hWc i).1
  have hopenU : ∀ A ∈ 𝒰, IsOpen A := h𝒰.2
  have hopenW : ∀ i, ∀ A ∈ W i, IsOpen A := fun i => (hWc i).2
  have memcov : ∀ (𝒱 : Set (Set X)), ⋃₀ 𝒱 = univ → ∀ x : X, ∃ A ∈ 𝒱, x ∈ A := by
    intro 𝒱 h x
    have hx : x ∈ ⋃₀ 𝒱 := by rw [h]; exact mem_univ x
    exact hx
  let U : 𝒰 → Set X := fun t => t.1
  have hUo : ∀ t : 𝒰, IsOpen (U t) := fun t => hopenU t.1 t.2
  have hcov : ∀ x : X, ∃ t : 𝒰, x ∈ U t := by
    intro x
    obtain ⟨A, hA, hxA⟩ := memcov 𝒰 hcovU x
    exact ⟨⟨A, hA⟩, hxA⟩
  have hwf : WellFounded (WellOrderingRel : 𝒰 → 𝒰 → Prop) := (WellOrderingRel.isWellOrder).wf
  let m : X → 𝒰 := fun x => hwf.min {t | x ∈ U t} (hcov x)
  have hm_mem : ∀ x, x ∈ U (m x) := fun x => hwf.min_mem {t | x ∈ U t} (hcov x)
  have hm_min : ∀ (x : X) (t : 𝒰), WellOrderingRel t (m x) → x ∉ U t :=
    fun x t ht hxt => hwf.not_lt_min {t' : 𝒰 | x ∈ U t'} (show t ∈ {t' : 𝒰 | x ∈ U t'} from hxt) ht
  -- the sets F_{t,i} are closed
  have hbF_closed : ∀ (i : ℕ) (t : 𝒰), IsClosed (bingF WellOrderingRel U (W i) t) := by
    intro i t
    unfold bingF
    rw [isClosed_compl_iff]
    exact (isOpen_starOfSetSet' (hopenW i) _).union
      (isOpen_iUnion fun t' => isOpen_iUnion fun _ => hUo t')
  -- and they lie in the members of the cover
  have hbF_sub : ∀ (i : ℕ) (t : 𝒰), bingF WellOrderingRel U (W i) t ⊆ U t := by
    intro i t x hx
    by_contra hxU
    obtain ⟨A, hA, hxA⟩ := memcov (W i) (hcovW i) x
    exact hx (Set.mem_union_left _ (mem_starOfSetSet_iff.2 ⟨A, hA, ⟨x, hxU, hxA⟩, hxA⟩))
  -- the sets F_{t,i} cover X
  have hFcov : ∀ x : X, ∃ i, x ∈ bingF WellOrderingRel U (W i) (m x) := by
    intro x
    obtain ⟨i, hi⟩ := hSt x (U (m x)) ⟨hUo (m x), hm_mem x⟩
    refine ⟨i, ?_⟩
    unfold bingF
    intro hmem
    rcases hmem with hst | hlow
    · obtain ⟨A, hA, ⟨y, hyM, hyA⟩, hxA⟩ := mem_starOfSetSet_iff.1 hst
      exact hyM (hi (mem_starOfPointSet_iff.2 ⟨A, hA, hxA, hyA⟩))
    · obtain ⟨t', ht'⟩ := Set.mem_iUnion.1 hlow
      obtain ⟨hR, hxt'⟩ := Set.mem_iUnion.1 ht'
      exact hm_min x t' hR hxt'
  -- for fixed `i` the family `F_{·,i}` is discrete
  have hdisc : ∀ i : ℕ, DiscreteFamily (fun t : 𝒰 => bingF WellOrderingRel U (W i) t) := by
    intro i x
    have hxSt : x ∈ starOfPointSet (W i) x := by
      obtain ⟨A, hA, hxA⟩ := memcov (W i) (hcovW i) x
      exact mem_starOfPointSet_iff.2 ⟨A, hA, hxA, hxA⟩
    have hNo : IsOpen (U (m x) ∩ starOfPointSet (W i) x) :=
      (hUo (m x)).inter (isOpen_starOfSetSet' (hopenW i) _)
    refine ⟨U (m x) ∩ starOfPointSet (W i) x, ⟨hNo, hm_mem x, hxSt⟩, ?_⟩
    have key : ∀ t : 𝒰, (U (m x) ∩ starOfPointSet (W i) x ∩
        bingF WellOrderingRel U (W i) t).Nonempty → t = m x := by
      rintro t ⟨y, ⟨hyU, hySt⟩, hyF⟩
      rcases trichotomous_of WellOrderingRel t (m x) with hlt | heq | hgt
      · exfalso
        obtain ⟨A, hA, hxA, hyA⟩ := mem_starOfPointSet_iff.1 hySt
        have hxnot : x ∉ U t := hm_min x t hlt
        exact hyF (Set.mem_union_left _
          (mem_starOfSetSet_iff.2 ⟨A, hA, ⟨x, hxnot, hxA⟩, hyA⟩))
      · exact heq
      · exfalso
        exact hyF (Set.mem_union_right _ (Set.mem_iUnion.2 ⟨m x, Set.mem_iUnion.2 ⟨hgt, hyU⟩⟩))
    intro t1 h1 t2 h2
    exact (key t1 h1).trans (key t2 h2).symm
  -- apply collectionwise normality to each `F_{·,i}`
  have hex : ∀ i : ℕ, ∃ V : 𝒰 → Set X, (∀ t, IsOpen (V t)) ∧
      (∀ t, bingF WellOrderingRel U (W i) t ⊆ V t) ∧ DiscreteFamily V := fun i =>
    hCN (↥𝒰) (fun t => bingF WellOrderingRel U (W i) t) (fun t => hbF_closed i t) (hdisc i)
  choose V hVo hVF hVd using hex
  -- shrink to the members of the cover
  have hVsh : ∀ n : ℕ, DiscreteFamily (fun t : 𝒰 => V n t ∩ U t) := by
    intro n x
    obtain ⟨N, hN, hsub⟩ := hVd n x
    refine ⟨N, hN, hsub.anti ?_⟩
    rintro t ⟨y, hy1, hy2, -⟩
    show (N ∩ V n t).Nonempty
    exact ⟨y, hy1, hy2⟩
  refine ⟨fun n => Set.range (fun t : 𝒰 => V n t ∩ U t),
    fun n => locallyFiniteSet_range_of_discrete (hVsh n), ?_, ?_⟩
  · intro n B hB
    obtain ⟨t, rfl⟩ := hB
    exact ⟨(hVo n t).inter (hUo t), t.1, t.2, Set.inter_subset_right⟩
  · intro x
    obtain ⟨i, hxF⟩ := hFcov x
    exact ⟨i, V i (m x) ∩ U (m x), ⟨m x, rfl⟩, hVF i (m x) hxF, hm_mem x⟩

/-- A metric on `Y` gives, for each discrete closed family, a pairwise disjoint open expansion. -/
private theorem metric_expansion {Y : Type u} [MetricSpace Y] (S : Type u) (F : S → Set Y)
    (hF : ∀ s, IsClosed (F s)) (hd : DiscreteFamily F) :
    ∃ U : S → Set Y, (∀ s, IsOpen (U s)) ∧ (∀ s, F s ⊆ U s) ∧
      ∀ s s' : S, s ≠ s' → U s ∩ U s' = ∅ := by
  have hdisj : ∀ s t : S, t ≠ s → Disjoint (F s) (F t) := by
    intro s t hts
    refine Set.disjoint_left.2 fun y hys hyt => hts ?_
    obtain ⟨N, ⟨hNo, hyN⟩, hsub⟩ := hd y
    have h1 : s ∈ {r | (N ∩ F r).Nonempty} := ⟨y, hyN, hys⟩
    have h2 : t ∈ {r | (N ∩ F r).Nonempty} := ⟨y, hyN, hyt⟩
    exact (hsub h1 h2).symm
  obtain ⟨G, hG⟩ : ∃ G : S → Set Y, ∀ s, G s = ⋃ t : {t : S // t ≠ s}, F t.1 :=
    ⟨fun s => ⋃ t : {t : S // t ≠ s}, F t.1, fun s => rfl⟩
  have hLF : LocallyFinite (fun t : S => F t) := locallyFiniteFamily_iff.1 hd.locallyFinite
  have hGc : ∀ s, IsClosed (G s) := fun s => by
    rw [hG s]
    exact (hLF.comp_injective (Subtype.val_injective (p := fun t : S => t ≠ s))).isClosed_iUnion
      (fun t => hF t.1)
  refine ⟨fun s => {y | Metric.infEDist y (F s) < Metric.infEDist y (G s)}, ?_, ?_, ?_⟩
  · intro s
    exact isOpen_lt Metric.continuous_infEDist Metric.continuous_infEDist
  · intro s y hy
    show Metric.infEDist y (F s) < Metric.infEDist y (G s)
    rw [Metric.infEDist_zero_of_mem hy]
    refine Metric.infEDist_pos_iff_notMem_closure.2 fun hc => ?_
    rw [(hGc s).closure_eq, hG s] at hc
    obtain ⟨t, hyt⟩ := Set.mem_iUnion.1 hc
    exact Set.disjoint_left.1 (hdisj s t.1 t.2) hy hyt
  · intro s t hst
    refine Set.eq_empty_iff_forall_notMem.2 fun y hy => ?_
    obtain ⟨h1, h2⟩ := hy
    have h1' : Metric.infEDist y (F s) < Metric.infEDist y (G s) := h1
    have h2' : Metric.infEDist y (F t) < Metric.infEDist y (G t) := h2
    have hFt : F t ⊆ G s := by
      intro z hz
      rw [hG s]
      exact Set.mem_iUnion.2 ⟨⟨t, hst.symm⟩, hz⟩
    have hFs : F s ⊆ G t := by
      intro z hz
      rw [hG t]
      exact Set.mem_iUnion.2 ⟨⟨s, hst⟩, hz⟩
    have a1 : Metric.infEDist y (G s) ≤ Metric.infEDist y (F t) := Metric.infEDist_anti hFt
    have a2 : Metric.infEDist y (G t) ≤ Metric.infEDist y (F s) := Metric.infEDist_anti hFs
    exact lt_irrefl _ (((h1'.trans_le a1).trans h2').trans_le a2)

/-- In a metric space, the balls of radii `1/(i+1)` form a development. -/
private theorem metric_isDevelopment {Y : Type u} [MetricSpace Y] :
    IsDevelopment (fun i : ℕ => Set.range (fun y : Y => Metric.ball y (1 / ((i : ℝ) + 1)))) := by
  refine And.intro (fun i => And.intro ?_ ?_) ?_
  · exact Set.eq_univ_of_forall fun y =>
      ⟨Metric.ball y _, ⟨y, rfl⟩, Metric.mem_ball_self (by positivity)⟩
  · rintro _ ⟨y, rfl⟩
    exact Metric.isOpen_ball
  · intro x U hU
    obtain ⟨hUo, hxU⟩ := hU
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hUo x hxU
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
    refine ⟨n, fun z hz => hball ?_⟩
    obtain ⟨A, hA, hxA, hzA⟩ := mem_starOfPointSet_iff.1 hz
    obtain ⟨c, rfl⟩ := hA
    simp only [Metric.mem_ball] at hxA hzA ⊢
    have h1 := dist_triangle x c z
    rw [dist_comm c z] at h1
    rw [dist_comm]
    linarith

/-- Engelking 5.4.1. (Bing's metrization criterion.) A topological space is metrizable if and only if it is
collectionwise normal and has a development. -/
theorem isMetrizable_iff_collectionwiseNormal_and_development
    (X : Type u) [TopologicalSpace X] :
    IsMetrizable X ↔ IsCollectionwiseNormal X ∧ ∃ W : ℕ → Set (Set X), IsDevelopment W := by
  constructor
  · intro hM
    have hMS : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hM
    have hT1 : T1Space X := inferInstance
    let : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
    refine ⟨(isCollectionwiseNormal_iff_exists_pairwise_disjoint_open_expansion).2
      (fun S F hF hd => metric_expansion S F hF hd), _, metric_isDevelopment⟩
  · rintro ⟨hC, W, hdev⟩
    obtain ⟨hT1, hCN⟩ := hC
    obtain ⟨hWc, hSt⟩ := hdev
    have hreg : IsRegularSpace X := by
      unfold IsRegularSpace
      refine ⟨hT1, fun x F hF hxF => ?_⟩
      have hcl : IsClosed ({x} : Set X) := isClosed_singleton
      let Fam : ULift.{u} Bool → Set X := fun b => if b.down then {x} else F
      have hFam : ∀ b, IsClosed (Fam b) := fun b => by
        show IsClosed (if b.down then ({x} : Set X) else F)
        split <;> assumption
      have hdF : DiscreteFamily Fam :=
        discrete_pair_bing hcl hF (Set.disjoint_singleton_left.2 hxF)
      obtain ⟨V, hVo, hVF, hVd⟩ := hCN (ULift.{u} Bool) Fam hFam hdF
      have hne : (ULift.up.{u} true) ≠ ULift.up.{u} false := by simp
      refine ⟨V (ULift.up true), V (ULift.up false), hVo _, hVo _,
        hVF (ULift.up true) (by simp [Fam]), ?_, Set.disjoint_iff_inter_eq_empty.1
          (disjoint_of_discrete hVd hne)⟩
      intro y hy
      exact hVF (ULift.up false) (by simpa [Fam] using hy)
    choose Bf hBlf hBref hBcov using fun i => exists_sigma_refinement hCN hWc hSt (W i) (hWc i)
    refine (isMetrizable_iff_isRegularSpace_and_exists_isBase_isSigmaLocallyFiniteSet X).2
      ⟨hreg, ⋃ i, ⋃ n, Bf i n, ?_, ?_⟩
    · unfold IsBase
      refine ⟨?_, ?_⟩
      · intro A hA
        obtain ⟨i, hA⟩ := Set.mem_iUnion.1 hA
        obtain ⟨n, hA⟩ := Set.mem_iUnion.1 hA
        exact (hBref i n A hA).1
      · intro V hV _
        refine ⟨{A | A ∈ ⋃ i, ⋃ n, Bf i n ∧ A ⊆ V}, fun A hA => hA.1, ?_⟩
        apply Set.Subset.antisymm
        · intro x hx
          obtain ⟨i, hi⟩ := hSt x V ⟨hV, hx⟩
          obtain ⟨n, B, hB, hxB⟩ := hBcov i x
          obtain ⟨A', hA', hBA'⟩ := (hBref i n B hB).2
          have hA'V : A' ⊆ V := fun z hz =>
            hi (mem_starOfPointSet_iff.2 ⟨A', hA', hBA' hxB, hz⟩)
          exact Set.mem_sUnion.2 ⟨B, ⟨Set.mem_iUnion.2 ⟨i, Set.mem_iUnion.2 ⟨n, hB⟩⟩,
            fun z hz => hA'V (hBA' hz)⟩, hxB⟩
        · exact Set.sUnion_subset fun A hA => hA.2
    · unfold IsSigmaLocallyFiniteSet
      refine ⟨fun k => Bf (Nat.unpair k).1 (Nat.unpair k).2, fun k => hBlf _ _, ?_⟩
      ext A
      constructor
      · intro hA
        obtain ⟨i, hA⟩ := Set.mem_iUnion.1 hA
        obtain ⟨n, hA⟩ := Set.mem_iUnion.1 hA
        exact Set.mem_iUnion.2 ⟨Nat.pair i n, by simpa only [Nat.unpair_pair] using hA⟩
      · intro hA
        obtain ⟨k, hA⟩ := Set.mem_iUnion.1 hA
        exact Set.mem_iUnion.2 ⟨(Nat.unpair k).1, Set.mem_iUnion.2 ⟨(Nat.unpair k).2, hA⟩⟩

end Engelking
