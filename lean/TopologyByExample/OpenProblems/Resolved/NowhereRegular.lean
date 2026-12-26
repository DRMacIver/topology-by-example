/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import Mathlib.NumberTheory.Real.Irrational
import TopologyByExample.OpenProblems.Resolved.NbhdSystem

/-!
# A Hausdorff compact-covering image of a separable metric space without ℵ₀-covers

The points are pairs of a rank `n : ℕ` and a rational number `q`, placed on the line at
`q + n √2`. A basic neighbourhood of a point consists of the points near it that have at least the
same rank. This space is countable, second countable and Hausdorff, and no nonempty open set is
covered by finitely many regular subspaces. So, given countably many regular subspaces, there is
a convergent sequence that is not caught by any of them. As every second countable Hausdorff space
is a compact-covering image of a separable metric space, this refutes the two parts of Question
4.9 in the survey of S. Lin and J. Zhang on point-countable covers, as formulated for Hausdorff
spaces and regular ℵ₀-subspaces. It says nothing about regular images.
The survey defines `ℵ₀`-spaces without regularity; for that definition the space is itself an
`ℵ₀`-space, so the question is not answered.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.NowhereRegular

open SpmAndArxivSurveys

/-! ### Compact-covering maps onto second countable Hausdorff spaces -/

section CompactCovering

variable {X : Type} [TopologicalSpace X]

/-- A countable family of open sets interpolates between compact sets and open sets. -/
private theorem exists_interpolating [SecondCountableTopology X] : ∃ C : ℕ → Set X,
    (∀ n, IsOpen (C n)) ∧ ∀ K U, IsCompact K → IsOpen U → K ⊆ U → ∃ n, K ⊆ C n ∧ C n ⊆ U := by
  obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis X
  have : Countable b := hbc.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat (Finset b)
  refine ⟨fun n ↦ ⋃ i ∈ e n, (i : Set X), fun n ↦ isOpen_biUnion fun i _ ↦ hb.isOpen i.property,
    fun K U hK hU hKU ↦ ?_⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun i : {i : b // (i : Set X) ⊆ U} ↦ (i : Set X))
    (fun i ↦ hb.isOpen i.val.property) fun x hx ↦ by
      obtain ⟨V, hV, hxV, hVU⟩ := hb.exists_subset_of_mem_open (hKU hx) hU
      exact mem_iUnion.mpr ⟨⟨⟨V, hV⟩, hVU⟩, hxV⟩
  obtain ⟨n, hn⟩ := he (t.image Subtype.val)
  refine ⟨n, fun x hx ↦ ?_, ?_⟩
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht hx)
    refine mem_iUnion₂.mpr ⟨i.val, ?_, hxi⟩
    rw [hn]
    exact Finset.mem_image_of_mem _ hi
  · refine iUnion₂_subset fun i hi ↦ ?_
    rw [hn] at hi
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hi
    exact j.property

variable [T2Space X] (C : ℕ → Set X)

/-- The sequence `σ` lists a neighbourhood base at `x`. -/
private def Lists (σ : ℕ → ℕ) (x : X) : Prop :=
  (∀ n, x ∈ C (σ n)) ∧ ∀ U, IsOpen U → x ∈ U → ∃ n, C (σ n) ⊆ U

variable {C}

private theorem Lists.unique {σ : ℕ → ℕ} {x y : X} (hx : Lists C σ x) (hy : Lists C σ y) :
    x = y := by
  by_contra hne
  obtain ⟨n, hn⟩ := hx.2 _ isClosed_singleton.isOpen_compl hne
  exact hn (hy.1 n) rfl

private theorem exists_compact (hC : ∀ K U, IsCompact K → IsOpen U → K ⊆ U →
    ∃ n, K ⊆ C n ∧ C n ⊆ U) (hCo : ∀ n, IsOpen (C n)) {K : Set X} (hK : IsCompact K) :
    ∃ L : Set (ℕ → ℕ), IsCompact L ∧ (∀ σ ∈ L, ∃ x ∈ K, Lists C σ x) ∧
      ∀ x ∈ K, ∃ σ ∈ L, Lists C σ x := by
  have step (n : ℕ) : ∃ (a b : ℕ) (S T : Set X), IsClosed S ∧ IsClosed T ∧ K ⊆ S ∪ T ∧
      S ∩ K ⊆ C a ∧ T ∩ K ⊆ C b ∧
      (closure (C n.unpair.2 ∩ K) ⊆ C n.unpair.1 →
        a = n.unpair.1 ∧ Disjoint (C n.unpair.2) T) := by
    by_cases h : closure (C n.unpair.2 ∩ K) ⊆ C n.unpair.1
    · obtain ⟨b, hb, -⟩ := hC (K \ C n.unpair.2) univ (hK.diff (hCo _)) isOpen_univ
        (subset_univ _)
      refine ⟨n.unpair.1, b, closure (C n.unpair.2 ∩ K), (C n.unpair.2)ᶜ, isClosed_closure,
        (hCo _).isClosed_compl, fun x hx ↦ ?_, inter_subset_left.trans h,
        fun x hx ↦ hb ⟨hx.2, hx.1⟩, fun _ ↦ ⟨rfl, disjoint_compl_right⟩⟩
      by_cases hxC : x ∈ C n.unpair.2
      · exact .inl (subset_closure ⟨hxC, hx⟩)
      · exact .inr hxC
    · obtain ⟨b, hb, -⟩ := hC K univ hK isOpen_univ (subset_univ _)
      exact ⟨b, b, univ, univ, isClosed_univ, isClosed_univ, fun _ _ ↦ .inl trivial,
        inter_subset_right.trans hb, inter_subset_right.trans hb, fun h' ↦ absurd h' h⟩
  choose a b S T hS hT hST hSa hTb hgood using step
  let σ (ε : ℕ → Bool) (n : ℕ) : ℕ := bif ε n then a n else b n
  let Z : Set (X × (ℕ → Bool)) :=
    {z | z.1 ∈ K ∧ ∀ n, (z.2 n = true ∧ z.1 ∈ S n) ∨ (z.2 n = false ∧ z.1 ∈ T n)}
  have hev (n : ℕ) (v : Bool) : IsClosed {z : X × (ℕ → Bool) | z.2 n = v} :=
    isClosed_eq ((continuous_apply n).comp continuous_snd) continuous_const
  have hZc : IsCompact Z := by
    refine (hK.prod isCompact_univ).of_isClosed_subset ?_ fun z hz ↦ ⟨hz.1, trivial⟩
    have he : Z = Prod.fst ⁻¹' K ∩ ⋂ n, (({z : X × (ℕ → Bool) | z.2 n = true} ∩ Prod.fst ⁻¹' S n) ∪
        ({z : X × (ℕ → Bool) | z.2 n = false} ∩ Prod.fst ⁻¹' T n)) := by
      ext z
      simp [Z]
    rw [he]
    refine (hK.isClosed.preimage continuous_fst).inter ?_
    exact isClosed_iInter fun n ↦ ((hev n true).inter ((hS n).preimage continuous_fst)).union
      ((hev n false).inter ((hT n).preimage continuous_fst))
  have hσ : Continuous fun z : X × (ℕ → Bool) ↦ σ z.2 := by
    refine continuous_pi fun n ↦ ?_
    exact (continuous_of_discreteTopology (f := fun v ↦ bif v then a n else b n)).comp
      ((continuous_apply n).comp continuous_snd)
  have hlist (z : X × (ℕ → Bool)) (hz : z ∈ Z) : Lists C (σ z.2) z.1 := by
    refine ⟨fun n ↦ ?_, fun U hU hxU ↦ ?_⟩
    · rcases hz.2 n with ⟨h, h'⟩ | ⟨h, h'⟩
      · simpa only [σ, h, Bool.cond_true, Bool.cond_false] using hSa n ⟨h', hz.1⟩
      · simpa only [σ, h, Bool.cond_true, Bool.cond_false] using hTb n ⟨h', hz.1⟩
    · obtain ⟨i, hi, hiU⟩ := hC {z.1} U isCompact_singleton hU (singleton_subset_iff.mpr hxU)
      obtain ⟨V, W, hV, hW, hxV, hKW, hVW⟩ := SeparatedNhds.of_isCompact_isCompact
        (isCompact_singleton (x := z.1)) (hK.diff (hCo i))
        (disjoint_singleton_left.mpr fun h ↦ h.2 (hi rfl))
      obtain ⟨j, hj, hjV⟩ := hC {z.1} V isCompact_singleton hV hxV
      let n := Nat.pair i j
      have hn1 : n.unpair.1 = i := by simp [n]
      have hn2 : n.unpair.2 = j := by simp [n]
      obtain ⟨ha, hd⟩ := hgood n (by
        rw [hn1, hn2]
        intro y hy
        by_contra hyi
        have hyK : y ∈ K := hK.isClosed.closure_subset_iff.mpr inter_subset_right hy
        exact disjoint_left.mp (hVW.closure_left hW)
          (closure_mono (inter_subset_left.trans hjV) hy) (hKW ⟨hyK, hyi⟩))
      refine ⟨n, ?_⟩
      rcases hz.2 n with ⟨h, -⟩ | ⟨-, h'⟩
      · simpa only [σ, h, Bool.cond_true, ha, hn1] using hiU
      · exact (disjoint_left.mp hd (hn2 ▸ hj rfl) h').elim
  refine ⟨(fun z ↦ σ z.2) '' Z, hZc.image hσ, ?_, fun x hx ↦ ?_⟩
  · rintro _ ⟨z, hz, rfl⟩
    exact ⟨z.1, hz.1, hlist z hz⟩
  · classical
    let z : X × (ℕ → Bool) := (x, fun n ↦ decide (x ∈ S n))
    have hz : z ∈ Z := by
      refine ⟨hx, fun n ↦ ?_⟩
      by_cases h : x ∈ S n
      · exact .inl ⟨decide_eq_true h, h⟩
      · exact .inr ⟨decide_eq_false h, (hST n hx).resolve_left h⟩
    exact ⟨_, mem_image_of_mem _ hz, hlist z hz⟩

private theorem exists_compactCovering (X : Type) [TopologicalSpace X] [T2Space X]
    [SecondCountableTopology X] : ∃ (M : Type) (_ : MetricSpace M) (f : M → X),
      SecondCountableTopology M ∧ IsCompactCoveringMap f := by
  obtain ⟨C, hCo, hC⟩ := exists_interpolating (X := X)
  let R : Set (ℕ → ℕ) := {σ | ∃ x, Lists C σ x}
  choose f hf using fun σ : R ↦ σ.property
  have hcov (K : Set X) (hK : IsCompact K) : ∃ L : Set R, IsCompact L ∧ f '' L = K := by
    obtain ⟨L, hL, h1, h2⟩ := exists_compact hC hCo hK
    refine ⟨Subtype.val ⁻¹' L, ?_, ?_⟩
    · rw [Subtype.isCompact_iff, Subtype.image_preimage_coe, inter_eq_right.mpr]
      · exact hL
      · exact fun σ hσ ↦ (h1 σ hσ).imp fun x hx ↦ hx.2
    · refine subset_antisymm ?_ fun x hx ↦ ?_
      · rintro _ ⟨σ, hσ, rfl⟩
        obtain ⟨x, hx, hl⟩ := h1 σ hσ
        rwa [(hf σ).unique hl]
      · obtain ⟨σ, hσ, hl⟩ := h2 x hx
        exact ⟨⟨σ, x, hl⟩, hσ, (hf _).unique hl⟩
  refine ⟨R, metrizableSpaceMetric R, f, inferInstanceAs (SecondCountableTopology R), ?_,
    fun x ↦ ?_, hcov⟩
  · refine continuous_iff_continuousAt.mpr fun σ U hU ↦ ?_
    obtain ⟨V, hVU, hV, hσV⟩ := mem_nhds_iff.mp hU
    obtain ⟨n, hn⟩ := (hf σ).2 V hV hσV
    have hc : Continuous fun τ : R ↦ τ.val n := (continuous_apply n).comp continuous_subtypeVal
    have ho : IsOpen {τ : R | τ.val n = σ.val n} :=
      (isOpen_discrete ({σ.val n} : Set ℕ)).preimage hc
    refine mem_map.mpr (mem_of_superset (ho.mem_nhds rfl) fun τ hτ ↦ hVU (hn ?_))
    change τ.val n = σ.val n at hτ
    exact hτ ▸ (hf τ).1 n
  · obtain ⟨L, -, hL⟩ := hcov {x} isCompact_singleton
    obtain ⟨σ, -, hσ⟩ := hL.ge rfl
    exact ⟨σ, hσ⟩

end CompactCovering

/-! ### The space -/

/-- A point has a rank and a rational coordinate. -/
@[ext]
private structure P where
  /-- The rank. -/
  rank : ℕ
  /-- The coordinate. -/
  coord : ℚ

/-- The place of a point on the line. -/
private noncomputable def pos (x : P) : ℝ := x.coord + x.rank * √2

private theorem pos_injective : Function.Injective pos := by
  intro x y h
  simp only [pos] at h
  have hr : x.rank = y.rank := by
    by_contra hne
    have hne' : (x.rank : ℝ) - y.rank ≠ 0 := sub_ne_zero.mpr (Nat.cast_injective.ne hne)
    refine irrational_sqrt_two ⟨(y.coord - x.coord) / ((x.rank : ℚ) - y.rank), ?_⟩
    push_cast
    rw [div_eq_iff hne']
    linarith
  rw [hr] at h
  exact P.ext hr (by exact_mod_cast add_right_cancel h)

private instance : Countable P :=
  Function.Injective.countable (f := fun x : P ↦ (x.rank, x.coord)) fun _ _ h ↦
    P.ext (congrArg Prod.fst h) (congrArg Prod.snd h)

/-- Each open set of the line contains points of every rank. -/
private theorem exists_rank {J : Set ℝ} (hJ : IsOpen J) (hne : J.Nonempty) (r : ℕ) :
    ∃ x : P, x.rank = r ∧ pos x ∈ J := by
  obtain ⟨t, ht⟩ := hne
  have hc : Continuous fun s : ℝ ↦ s + r * √2 := continuous_id.add continuous_const
  obtain ⟨q, hq⟩ := Rat.denseRange_cast.exists_mem_open (hJ.preimage hc)
    ⟨t - r * √2, by simpa using ht⟩
  exact ⟨⟨r, q⟩, rfl, hq⟩

private noncomputable def S : NbhdSystem P where
  g k x := {y | x.rank ≤ y.rank ∧ |pos y - pos x| < 1 / ((k : ℝ) + 1)}
  self k x := ⟨le_rfl, by simpa using Nat.one_div_pos_of_nat (α := ℝ) (n := k)⟩
  anti x k l h y hy := ⟨hy.1, hy.2.trans_le (Nat.one_div_le_one_div h)⟩
  nbhd k x w hw := by
    obtain ⟨l, hl⟩ := exists_nat_one_div_lt (sub_pos.mpr hw.2)
    refine ⟨l, fun y hy ↦ ⟨hw.1.trans hy.1, ?_⟩⟩
    have := abs_sub_le (pos y) (pos w) (pos x)
    have := hy.2
    linarith

private noncomputable instance : TopologicalSpace P := S.topology

private instance : S.Compatible := ⟨rfl⟩

private theorem pos_continuous : Continuous pos := by
  refine continuous_iff_continuousAt.mpr fun x ↦
    ((S.hasBasis x).tendsto_iff Metric.nhds_basis_ball).mpr fun ε hε ↦ ?_
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  exact ⟨n, trivial, fun y hy ↦ hy.2.trans hn⟩

private instance : T2Space P := .of_injective_continuous pos_injective pos_continuous

private instance : SecondCountableTopology P := by
  refine S.isTopologicalBasis.secondCountableTopology ?_
  refine (countable_range fun i : ℕ × P ↦ S.g i.1 i.2).mono ?_
  rintro _ ⟨n, z, rfl⟩
  exact ⟨(n, z), rfl⟩

private theorem isOpen_rank (r : ℕ) : IsOpen {x : P | r ≤ x.rank} :=
  S.isOpen_iff.mpr fun _ hx ↦ ⟨0, fun _ hy ↦ le_trans hx hy.1⟩

/-- If the points of high rank in a regular subspace are dense on an open set of the line, then
its points of low rank are nowhere dense there. -/
private theorem avoid_low {A : Set P} (hA : RegularSpace A) {I : Set ℝ}
    (hd : ∀ J ⊆ I, IsOpen J → J.Nonempty → ∀ m, ∃ x ∈ A, m ≤ x.rank ∧ pos x ∈ J) (r : ℕ)
    {I' : Set ℝ} (hI' : I' ⊆ I) (ho : IsOpen I') (hne : I'.Nonempty) :
    ∃ J ⊆ I', IsOpen J ∧ J.Nonempty ∧ ∀ x ∈ A, pos x ∈ J → r < x.rank := by
  by_contra! hcon
  obtain ⟨x, hxA, hxr, hxI⟩ := hd I' hI' ho hne (r + 1)
  obtain ⟨t, ht, htc, htr⟩ := exists_mem_nhds_isClosed_subset
    (((isOpen_rank (r + 1)).preimage continuous_subtypeVal).mem_nhds
      (show (⟨x, hxA⟩ : A) ∈ Subtype.val ⁻¹' {x : P | r + 1 ≤ x.rank} from hxr))
  obtain ⟨u, hu, hut⟩ := mem_nhds_subtype A _ t |>.mp ht
  obtain ⟨k, -, hk⟩ := (S.hasBasis x).mem_iff.mp hu
  have hball (y : P) (l : ℕ) : pos y ∈ Metric.ball (pos y) (1 / ((l : ℝ) + 1)) :=
    Metric.mem_ball_self Nat.one_div_pos_of_nat
  obtain ⟨z, hzA, hzJ, hzr⟩ := hcon (I' ∩ Metric.ball (pos x) (1 / ((k : ℝ) + 1)))
    inter_subset_left (ho.inter Metric.isOpen_ball) ⟨pos x, hxI, hball x k⟩
  have hzt : (⟨z, hzA⟩ : A) ∈ t := by
    refine htc.closure_subset (mem_closure_iff_nhds.mpr fun v hv ↦ ?_)
    obtain ⟨u', hu', hut'⟩ := mem_nhds_subtype A _ v |>.mp hv
    obtain ⟨l, -, hl⟩ := (S.hasBasis z).mem_iff.mp hu'
    obtain ⟨w, hwA, hwr, hwJ⟩ := hd
      ((I' ∩ Metric.ball (pos x) (1 / ((k : ℝ) + 1))) ∩ Metric.ball (pos z) (1 / ((l : ℝ) + 1)))
      ((inter_subset_left.trans inter_subset_left).trans hI')
      ((ho.inter Metric.isOpen_ball).inter Metric.isOpen_ball) ⟨pos z, hzJ, hball z l⟩
      (max x.rank z.rank)
    exact ⟨⟨w, hwA⟩, hut' (hl ⟨(le_max_right _ _).trans hwr, hwJ.2⟩),
      hut (hk ⟨(le_max_left _ _).trans hwr, hwJ.1.2⟩)⟩
  have : r + 1 ≤ z.rank := htr hzt
  omega

/-- Finitely many regular subspaces leave gaps in all high ranks. -/
private theorem exists_gaps {ι : Type} (A : ι → Set P) (hA : ∀ i, RegularSpace (A i))
    (s : Finset ι) (I : Set ℝ) (hI : IsOpen I) (hne : I.Nonempty) :
    ∃ J ⊆ I, IsOpen J ∧ J.Nonempty ∧ ∃ m, ∀ r ≥ m, ∀ I' ⊆ J, IsOpen I' → I'.Nonempty →
      ∃ J' ⊆ I', IsOpen J' ∧ J'.Nonempty ∧ ∀ i ∈ s, ∀ x ∈ A i, x.rank = r → pos x ∉ J' := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨I, Subset.rfl, hI, hne, 0, fun r _ I' _ h1 h2 ↦
      ⟨I', Subset.rfl, h1, h2, fun i hi ↦ absurd hi (Finset.notMem_empty i)⟩⟩
  | insert j s _ ih =>
    obtain ⟨J, hJI, hJ, hJne, m, hm⟩ := ih
    by_cases hd : ∀ J₁ ⊆ J, IsOpen J₁ → J₁.Nonempty → ∀ m, ∃ x ∈ A j, m ≤ x.rank ∧ pos x ∈ J₁
    · refine ⟨J, hJI, hJ, hJne, m, fun r hr I' hI' h1 h2 ↦ ?_⟩
      obtain ⟨J₁, hJ₁, h3, h4, h5⟩ := hm r hr I' hI' h1 h2
      obtain ⟨J₂, hJ₂, h6, h7, h8⟩ := avoid_low (hA j) hd r (hJ₁.trans hI') h3 h4
      refine ⟨J₂, hJ₂.trans hJ₁, h6, h7, fun i hi x hx hxr hxJ ↦ ?_⟩
      rcases Finset.mem_insert.mp hi with rfl | hi
      · exact (h8 x hx hxJ).ne' hxr
      · exact h5 i hi x hx hxr (hJ₂ hxJ)
    · push Not at hd
      obtain ⟨J₁, hJ₁, h3, h4, m₁, h5⟩ := hd
      refine ⟨J₁, hJ₁.trans hJI, h3, h4, max m m₁, fun r hr I' hI' h1 h2 ↦ ?_⟩
      obtain ⟨J₂, hJ₂, h6, h7, h8⟩ :=
        hm r ((le_max_left _ _).trans hr) I' (hI'.trans hJ₁) h1 h2
      refine ⟨J₂, hJ₂, h6, h7, fun i hi x hx hxr hxJ ↦ ?_⟩
      rcases Finset.mem_insert.mp hi with rfl | hi
      · exact h5 x hx (hxr ▸ (le_max_right _ _).trans hr) (hI' (hJ₂ hxJ))
      · exact h8 i hi x hx hxr hxJ

/-- Countably many regular subspaces do not catch all convergent sequences. -/
private theorem exists_sequence (A : ℕ → Set P) (hA : ∀ i, RegularSpace (A i)) :
    ∃ (s : ℕ → P) (x : P), Tendsto s atTop (𝓝 x) ∧ ∀ n, ∀ i ≤ n, s n ∉ A i := by
  let x : P := ⟨0, 0⟩
  have key (n : ℕ) : ∃ y ∈ S.g n x, ∀ i ≤ n, y ∉ A i := by
    obtain ⟨J, hJI, hJ, hJne, m, hm⟩ := exists_gaps A hA (Finset.range (n + 1))
      (Metric.ball (pos x) (1 / ((n : ℝ) + 1))) Metric.isOpen_ball
      ⟨pos x, Metric.mem_ball_self Nat.one_div_pos_of_nat⟩
    obtain ⟨J', hJ', h1, h2, h3⟩ := hm m le_rfl J Subset.rfl hJ hJne
    obtain ⟨y, hyr, hy⟩ := exists_rank h1 h2 m
    exact ⟨y, ⟨Nat.zero_le _, hJI (hJ' hy)⟩, fun i hi hyA ↦
      h3 i (Finset.mem_range_succ_iff.mpr hi) y hyA hyr hy⟩
  choose s hs hsA using key
  refine ⟨s, x, (S.hasBasis x).tendsto_right_iff.mpr fun n _ ↦ ?_, hsA⟩
  exact eventually_atTop.mpr ⟨n, fun k hk ↦ S.anti x hk (hs k)⟩

/-- For a point-countable family of regular subspaces some convergent sequence leaves each
member. -/
private theorem exists_escaping {ℋ : Set (Set P)} (hc : IsPointCountableSet ℋ)
    (hr : ∀ A ∈ ℋ, RegularSpace A) : ∃ (s : ℕ → P) (x : P), Tendsto s atTop (𝓝 x) ∧
      ∀ A ∈ ℋ, ∃ N, ∀ n ≥ N, s n ∉ A := by
  let ℋ' : Set (Set P) := insert ∅ (⋃ x : P, {A ∈ ℋ | x ∈ A})
  have hc' : ℋ'.Countable := (countable_iUnion hc).insert ∅
  obtain ⟨A, hA⟩ := hc'.exists_eq_range ⟨∅, mem_insert _ _⟩
  have hAr (i : ℕ) : RegularSpace (A i) := by
    rcases (hA ▸ mem_range_self i : A i ∈ ℋ') with h | h
    · rw [h]
      infer_instance
    · obtain ⟨x, hx⟩ := mem_iUnion.mp h
      exact hr _ hx.1
  obtain ⟨s, x, hs, hsA⟩ := exists_sequence A hAr
  refine ⟨s, x, hs, fun B hB ↦ ?_⟩
  rcases B.eq_empty_or_nonempty with rfl | ⟨z, hz⟩
  · exact ⟨0, fun _ _ ↦ id⟩
  · obtain ⟨i, rfl⟩ := (hA ▸ mem_insert_of_mem _ (mem_iUnion.mpr ⟨z, hB, hz⟩) : B ∈ range A)
    exact ⟨i, fun n hn ↦ hsA n i hn⟩

private theorem exists_image : ∃ (M : Type) (_ : MetricSpace M) (f : M → P),
    IsLocallySeparable M ∧ IsCompactCoveringMap f ∧
      ∀ x, SeparableSpace (f ⁻¹' {x} : Set M) := by
  obtain ⟨M, _, f, hM, hf⟩ := exists_compactCovering P
  exact ⟨M, _, f, fun x ↦ ⟨univ, isOpen_univ, trivial, inferInstance⟩, hf,
    fun x ↦ inferInstance⟩

public section

/-- TBE-OP-4376: a Hausdorff pseudo-sequence-covering `s`-image of a locally separable metric
space need not have a point-countable `cs*`-cover by ℵ₀-subspaces. -/
theorem op4376 : ¬ LinZhangPseudoSeqCoveringSImageLocSepHasCsStarCoverAleph0 := by
  intro h
  obtain ⟨M, _, f, hM, hf, hs⟩ := exists_image
  obtain ⟨ℋ, hc, ⟨-, hcs⟩, hr⟩ := h P ⟨M, _, f, hM, ⟨hf.1, hf.2.1, fun y y₀ hy ↦
    hf.2.2 _ (by rw [union_singleton]; exact hy.isCompact_insert_range)⟩, hs⟩
  obtain ⟨s, x, hsx, hesc⟩ := exists_escaping hc fun A hA ↦ (hr A hA).1
  obtain ⟨A, hA, hinf⟩ := hcs s x hsx
  obtain ⟨N, hN⟩ := hesc A hA
  exact hinf ((finite_lt_nat N).subset fun n hn ↦ not_le.mp fun h ↦ hN n h hn)

/-- TBE-OP-4372: a Hausdorff compact-covering `s`-image of a locally separable metric space need
not have a point-countable `k`-cover by ℵ₀-subspaces. -/
theorem op4372 : ¬ LinZhangCompactCoveringSImageLocSepHasKCoverAleph0 := by
  intro h
  obtain ⟨ℋ, hc, hk, hr⟩ := h P exists_image
  obtain ⟨s, x, hsx, hesc⟩ := exists_escaping hc fun A hA ↦ (hr A hA).1
  obtain ⟨F, hF, hcov⟩ := hk _ hsx.isCompact_insert_range
  choose! N hN using hesc
  obtain ⟨A, hA, hsA⟩ := mem_iUnion₂.mp
    (hcov (mem_insert_of_mem _ (mem_range_self (F.sup N))))
  exact hN A (hF A hA) _ (Finset.le_sup hA) hsA

end

end TopologyByExample.OpenProblems.Resolved.NowhereRegular
