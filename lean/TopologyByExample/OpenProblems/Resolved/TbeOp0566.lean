/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.Axioms.PFAConsequences
import TopologyByExample.OpenProblems.Resolved.OrbitFibre
public import TopologyByExample.OpenProblems.Resolved.RemainderTrivialUnderOCA
public import TopologyByExample.OpenProblems.Resolved.CoronaCH

/-!
# Lifting homeomorphisms of Higson coronas under OCA

We prove both parts of Banakh and Protasov's Problem 3.7 under the Open
Colouring Axiom. For the rigidity theorem under OCA and MA(ℵ₁), see
A. Vignati, *Rigidity of Higson coronas*, arXiv:2502.10073. Here we use
clopen subsets of the Stone–Čech remainder throughout the lifting argument.

For metrizable finitary coarse structures a finite-to-one lift of a map of
Higson coronas respects entourages. If both directions of a homeomorphism
have finite-to-one lifts, those lifts are coarse inverses.

The separating function uses the ratio estimate from OrbitFibre, written by Claude Opus 5.6
(Anthropic's AI model) under the direction of Deklan Webster.

Under OCA we lift maps to ℕ* which send nonempty open sets to sets with nonempty
interior. We adapt FinalCore and Stone from the OcaTrivial modules, written by
Claude (Anthropic's AI model) under the direction of Lucas Wiman and later
consolidated by Antigravity (Google's AI model) with extensions by Codex
(OpenAI's AI model) under the direction of David R. MacIver. The decomposition
follows De Bondt, Farah and Vignati, *Trivial isomorphisms between reduced products*,
Theorem 4.7, arXiv:2307.06731.

Two families of finite annuli suffice to cover a cofinite set. In each
family the annulus index is locally constant on increasingly large balls.
It induces a quasi-open map on an open part of the corona. Lifting that
map identifies corresponding finite blocks in the other space.

To select individual points, take one centre per block and a sequence
of radii tending to infinity. Use clopen sets in the other remainder to
mark the corresponding balls, allowing a little enlargement. Nested balls
give nested markers after enlargement, with finitely many exceptions for
each pair of sequences. The selector argument in `Marker` uses OCA and
Baire category to choose one point for every possible centre, eventually
respecting the marks for every sequence. Compare De Bondt and Vignati,
*A metric lifting theorem*, arXiv:2411.11127, §2. Shrinking the rate of
growth of the radii tests the resulting lift against any prescribed
pair of disjoint neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0566

open QagtPartQ3

private abbrev R := Set (ℕ × ℕ)
private abbrev diag : R := {p | p.1 = p.2}
private def sq (E : R) : R := {p | ∃ z, (p.1, z) ∈ E ∧ (z, p.2) ∈ E}
private def rev (E : R) : R := {p | (p.2, p.1) ∈ E}

variable {H : Set R}

private structure Base (H : Set R) where
  D : ℕ → R
  start : D 0 = diag
  mono : Monotone D
  flip : ∀ n x y, (x, y) ∈ D n → (y, x) ∈ D n
  mul : ∀ n, sq (D n) ⊆ D (n+1)
  mem : ∀ n, D n ∈ H
  cofinal : ∀ E ∈ H, ∃ n, E ⊆ D n

private theorem base (hf : IsFinitaryCoarseNat H) (hm : IsMetrizableCoarseNat H) :
    Nonempty (Base H) := by
  obtain ⟨B, hb, hc, h⟩ := hm
  obtain ⟨F, hF⟩ := hc.exists_eq_range (let ⟨E, hE, _⟩ := h _ hf.1.1; ⟨E, hE⟩)
  let step (n : ℕ) (A : R) := A ∪ (sq A ∪ (F n ∪ rev (F n)))
  let D : ℕ → R := Nat.rec diag step
  have he (n) : D (n+1) = step n (D n) := rfl
  obtain ⟨hd, _, hu, hi, hp, _⟩ := hf.1
  refine ⟨D, rfl, monotone_nat_of_le_succ (fun _ ↦ subset_union_left), ?_,
    fun _ ↦ subset_union_left.trans subset_union_right, ?_, ?_⟩
  · intro n
    induction n with
    | zero => exact fun _ _ hxy ↦ Eq.symm hxy
    | succ n ih =>
      intro x y hxy
      rw [he] at hxy ⊢
      rcases hxy with hxy | ⟨z, hz, hz'⟩ | hxy | hxy
      · exact Or.inl (ih _ _ hxy)
      · exact Or.inr (Or.inl ⟨z, ih _ _ hz', ih _ _ hz⟩)
      · exact Or.inr (Or.inr (Or.inr hxy))
      exact Or.inr (Or.inr (Or.inl hxy))
  · intro n
    induction n with
    | zero => exact hd
    | succ n ih =>
      have hn : F n ∈ H := hb (hF.symm ▸ mem_range_self n)
      exact hu _ ih _ (hu _ (hp _ ih _ ih) _ (hu _ hn _ (hi _ hn)))
  intro E hE
  obtain ⟨A, ha, hs⟩ := h E hE
  obtain ⟨n, rfl⟩ := (show A ∈ range F from hF ▸ ha)
  exact ⟨n+1, fun _ hx ↦ Or.inr (Or.inr (Or.inl (hs hx)))⟩

variable (b : Base H) (hf : IsFinitaryCoarseNat H)

private def near (A : Set ℕ) (n : ℕ) := {x | ∃ a ∈ A, (a, x) ∈ b.D n}

include hf in
private theorem finite_near {A : Set ℕ} (ha : A.Finite) (n : ℕ) : (near b A n).Finite := by
  obtain ⟨_, h⟩ := hf.2 _ (b.mem n)
  refine (ha.biUnion fun a _ ↦ (h a).1).subset ?_
  rintro x ⟨a, hA, hx⟩
  exact mem_iUnion₂.mpr ⟨a, hA, hx⟩

include hf in
private theorem reached {A : Set ℕ} (ha : A.Nonempty) (x : ℕ) : ∃ n, x ∈ near b A n := by
  obtain ⟨a, ha⟩ := ha
  obtain ⟨n, hn⟩ := b.cofinal _ (hf.1.2.2.2.2.2 a x)
  exact ⟨n, a, ha, hn rfl⟩

open Classical in
private noncomputable def rank {A : Set ℕ} (ha : A.Nonempty) (x : ℕ) : ℕ :=
  Nat.find (reached b hf ha x)

private theorem rank_le {A : Set ℕ} (ha : A.Nonempty) {x n : ℕ} :
    rank b hf ha x ≤ n ↔ x ∈ near b A n := by
  classical
  constructor
  · intro h
    obtain ⟨a, hA, hh⟩ := Nat.find_spec (reached b hf ha x)
    exact ⟨a, hA, b.mono h hh⟩
  exact Nat.find_min' (reached b hf ha x)

private theorem rank_zero {A : Set ℕ} (ha : A.Nonempty) {x : ℕ} :
    rank b hf ha x = 0 ↔ x ∈ A := by
  rw [← Nat.le_zero, rank_le, near, b.start]
  simp [diag]

private theorem rank_diff {A : Set ℕ} (ha : A.Nonempty) {x y n : ℕ} (h : (x, y) ∈ b.D n) :
    |(rank b hf ha y : ℝ) - rank b hf ha x| ≤ n + 1 := by
  have aux (x y : ℕ) (h : (x, y) ∈ b.D n) :
      (rank b hf ha y : ℝ) ≤ rank b hf ha x + (n + 1) := by
    let m := max n (rank b hf ha x)
    obtain ⟨a, hA, hx⟩ := (rank_le b hf ha).mp (le_max_right n (rank b hf ha x))
    have hy : rank b hf ha y ≤ m + 1 :=
      (rank_le b hf ha).mpr ⟨a, hA, b.mul m ⟨x, hx, b.mono (le_max_left _ _) h⟩⟩
    exact_mod_cast (show rank b hf ha y ≤ rank b hf ha x + (n + 1) by omega)
  rw [abs_le]
  constructor <;> linarith [aux x y h, aux y x (b.flip n x y h)]

include hf in
private theorem separator {A B : Set ℕ} (ha : A.Nonempty) (hb : B.Nonempty)
    (hd : Disjoint A B) (hs : ∀ n, (near b A n ∩ near b B n).Finite) :
    ∃ f, IsSlowlyOscillatingNat H f ∧ (∀ x ∈ A, f x = 0) ∧ ∀ x ∈ B, f x = 1 := by
  let a (x) : ℝ := rank b hf ha x
  let c (x) : ℝ := rank b hf hb x
  have hpos (x) : 0 < a x + c x := by
    have h : 0 < rank b hf ha x + rank b hf hb x := by
      by_contra! he
      exact disjoint_left.mp hd ((rank_zero b hf ha (x := x)).mp (by omega))
        ((rank_zero b hf hb).mp (by omega))
    unfold a c
    exact_mod_cast h
  let f (x) := a x / (a x + c x)
  have bound (n : ℕ) (ε : ℝ) (he : 0 < ε) :
      ∃ S : Set ℕ, S.Finite ∧ ∀ x ∉ S, ∀ y, (x, y) ∈ b.D n → |f x - f y| < ε := by
    obtain ⟨N, hn⟩ := exists_nat_gt ((n+1 : ℝ) / ε)
    refine ⟨_, hs N, ?_⟩
    intro x hx y hy
    have h1 := OrbitFibre.quotient_bound (Nat.cast_nonneg _) (Nat.cast_nonneg _)
      (hpos y) (hpos x) (rank_diff b hf ha (b.flip _ _ _ hy))
      (rank_diff b hf hb (b.flip _ _ _ hy))
    apply lt_of_le_of_lt h1
    have hh : (N : ℝ) < a x + c x := by
      unfold a c
      have hh : N < rank b hf ha x + rank b hf hb x := by
        by_contra! hn'
        exact hx ⟨(rank_le b hf ha).mp (by omega), (rank_le b hf hb).mp (by omega)⟩
      exact_mod_cast hh
    rw [div_lt_iff₀ (hpos x)]
    rw [div_lt_iff₀ he] at hn
    exact hn.trans (by rw [mul_comm ε]; exact mul_lt_mul_of_pos_right hh he)
  refine ⟨f, ⟨⟨1, ?_⟩, ?_⟩, ?_, ?_⟩
  · intro x
    unfold f a c
    rw [abs_of_nonneg (by positivity)]
    exact div_le_one_of_le₀ (le_add_of_nonneg_right (Nat.cast_nonneg _)) (hpos x).le
  · intro ε he E hE
    obtain ⟨n, hn⟩ := b.cofinal E hE
    obtain ⟨S, hs, h⟩ := bound n _ (half_pos he)
    refine ⟨hs.toFinset, fun x hx y z hy hz ↦ ?_⟩
    have hh := h x (fun h ↦ hx (hs.mem_toFinset.mpr h))
    rw [← Real.dist_eq]
    apply lt_of_le_of_lt (dist_triangle _ (f x) _)
    rw [dist_comm (f y), Real.dist_eq, Real.dist_eq]
    exact (add_lt_add (hh _ (hn hy)) (hh _ (hn hz))).trans_eq (add_halves ε)
  · intro x hx
    simp [f, a, (rank_zero b hf ha).mpr hx]
  intro x hx
  have h : c x = 0 := by simp [c, (rank_zero b hf hb).mpr hx]
  have hp := hpos x
  rw [h, add_zero] at hp
  simp [f, h, hp.ne']


include hf in
private theorem finite_mem {E : R} (he : E.Finite) : E ∈ H := by
  induction E, he using Set.Finite.induction_on with
  | empty => exact hf.1.2.1 _ hf.1.1 _ (empty_subset _)
  | @insert p E _ _ ih =>
    rw [← singleton_union]
    exact hf.1.2.2.1 _ (hf.1.2.2.2.2.2 p.1 p.2) _ ih

variable {ι : Type} {u v : ι → ℕ}

include b hf in
private theorem separate_pairs (hu : Tendsto u cofinite cofinite)
    (hv : Tendsto v cofinite cofinite) (he : range (fun i ↦ (u i, v i)) ∉ H) :
    ∃ w : ℕ → ι, Injective w ∧ ∃ f, IsSlowlyOscillatingNat H f ∧
      (∀ n, f (u (w n)) = 0) ∧ ∀ n, f (v (w n)) = 1 := by
  classical
  have freq (n) : ∃ᶠ i in cofinite, (u i, v i) ∉ b.D n := by
    intro h
    have h' := eventually_cofinite.mp h
    apply he
    refine hf.1.2.1 _ (hf.1.2.2.1 _ (b.mem n) _
      (finite_mem hf (h'.image fun i ↦ (u i, v i)))) _ ?_
    rintro _ ⟨i, rfl⟩
    by_cases hi : (u i, v i) ∈ b.D n
    · exact Or.inl hi
    exact Or.inr ⟨i, fun h ↦ h hi, rfl⟩
  let P (x : ℕ × ι) := (u x.2, v x.2) ∉ b.D x.1
  let R (x y : ℕ × ι) := x.1 < y.1 ∧ x.2 ≠ y.2 ∧
    (u x.2, v y.2) ∉ b.D y.1 ∧ (u y.2, v x.2) ∉ b.D y.1
  obtain ⟨w, hw, hr⟩ := exists_seq_of_forall_finset_exists P R (by
    intro s _
    let n := s.sup Prod.fst + 1
    obtain ⟨_, h⟩ := hf.2 _ (b.mem n)
    have hR : ∀ᶠ i in cofinite, ∀ x ∈ s, R x (n, i) := by
      refine eventually_all_finite s.finite_toSet |>.mpr ?_
      intro x hx
      filter_upwards [eventually_cofinite_ne x.2,
        hv.eventually ((h (u x.2)).1.eventually_cofinite_notMem),
        hu.eventually ((h (v x.2)).2.2.1.eventually_cofinite_notMem)] with i hi ha hb
      exact ⟨Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hx), hi.symm, ha, hb⟩
    obtain ⟨i, hi, hi'⟩ := ((freq n).and_eventually hR).exists
    exact ⟨(n, i), hi, hi'⟩)
  let t (n) := (w n).2
  let a := u ∘ t
  let c := v ∘ t
  have ht : Injective t := by
    intro i j he
    rcases lt_trichotomy i j with h | h | h
    · exact ((hr i j h).2.1 he).elim
    · exact h
    exact ((hr j i h).2.1 he.symm).elim
  have hg : StrictMono fun i ↦ (w i).1 := fun i j h ↦ (hr i j h).1
  have far (i j : ℕ) : (a i, c j) ∉ b.D i := by
    intro h
    rcases lt_trichotomy i j with hij | rfl | hij
    · exact (hr i j hij).2.2.1 (b.mono ((hg.id_le i).trans (hg hij).le) h)
    · exact hw i (b.mono (hg.id_le i) h)
    exact (hr j i hij).2.2.2 (b.mono (hg.id_le i) h)
  have hd : Disjoint (range a) (range c) := by
    rw [disjoint_left]
    rintro _ ⟨i, rfl⟩ ⟨j, he⟩
    apply far i j
    apply b.mono (Nat.zero_le i)
    rw [b.start]
    exact he.symm
  have hs (n : ℕ) : (near b (range a) n ∩ near b (range c) n).Finite := by
    refine (finite_near b hf ((finite_Iic n).image a) n).subset ?_
    rintro x ⟨⟨_, ⟨i, rfl⟩, hi⟩, _, ⟨j, rfl⟩, hj⟩
    have h : (a i, c j) ∈ b.D (n + 1) := b.mul n ⟨x, hi, b.flip _ _ _ hj⟩
    exact ⟨_, ⟨i, show i ≤ n from le_of_not_gt fun h' ↦ far i j (b.mono h' h), rfl⟩, hi⟩
  obtain ⟨f, hf', ha, hc⟩ := separator b hf (range_nonempty a) (range_nonempty c) hd hs
  exact ⟨t, ht, f, hf', fun n ↦ ha _ (mem_range_self n), fun n ↦ hc _ (mem_range_self n)⟩


variable {K : Type} [TopologicalSpace K] {q : BetaNatRemainder → K}

private def push (p : BetaNatRemainder) (u : ℕ → ℕ) (hu : Tendsto u cofinite cofinite) :
    BetaNatRemainder :=
  ⟨p.val.map u, (map_mono p.property).trans hu⟩

private theorem push_comp (p : BetaNatRemainder) {f g : ℕ → ℕ}
    (hf : Tendsto f cofinite cofinite) (hg : Tendsto g cofinite cofinite) :
    push p (g ∘ f) (hg.comp hf) = push (push p f hf) g hg :=
  Subtype.ext (Ultrafilter.map_map _ _ _).symm

include hf in
private theorem agree (hq : IsHigsonCoronaMap H K q) (p : BetaNatRemainder)
    {x y : ℕ → ℕ} (hx : Tendsto x cofinite cofinite) (hy : Tendsto y cofinite cofinite)
    {E : R} (he : E ∈ H) (hxy : ∀ n, (x n, y n) ∈ E) :
    q (push p x hx) = q (push p y hy) := by
  apply (hq.2.2.2.2 _ _).mpr
  intro f h r s hr hs
  have hr' : Tendsto (f ∘ x) (p.val : Filter ℕ) (𝓝 r) := tendsto_map'_iff.mp hr
  have hs' : Tendsto (f ∘ y) (p.val : Filter ℕ) (𝓝 s) := tendsto_map'_iff.mp hs
  have hh : Tendsto (fun n ↦ f (x n) - f (y n)) (p.val : Filter ℕ) (𝓝 0) := by
    refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
    obtain ⟨B, hb⟩ := h.2 ε hε _ (hf.1.2.2.1 _ he _ hf.1.1)
    filter_upwards [(hx.mono_left p.property).eventually B.eventually_cofinite_notMem] with n hn
    rw [Real.dist_eq, sub_zero]
    exact hb _ hn _ _ (Or.inr rfl) (Or.inl (hxy n))
  exact sub_eq_zero.mp (tendsto_nhds_unique (hr'.sub hs') hh)

include hf in
private theorem detect (hm : IsMetrizableCoarseNat H) (hq : IsHigsonCoronaMap H K q)
    (hu : Tendsto u cofinite cofinite) (hv : Tendsto v cofinite cofinite)
    (h : ∀ (w : ℕ → ι) (hw : Injective w) (p : BetaNatRemainder),
        q (push p (u ∘ w) (hu.comp hw.tendsto_cofinite)) =
          q (push p (v ∘ w) (hv.comp hw.tendsto_cofinite))) :
    range (fun i ↦ (u i, v i)) ∈ H := by
  by_contra he
  obtain ⟨b⟩ := base hf hm
  obtain ⟨w, hw, f, hslow, h0, h1⟩ := separate_pairs b hf hu hv he
  let p : BetaNatRemainder := ⟨Ultrafilter.of cofinite, Ultrafilter.of_le _⟩
  have eq := (hq.2.2.2.2 _ _).mp (h w hw p) f hslow 0 1
  apply zero_ne_one (α := ℝ)
  apply eq
  · change Tendsto f (map (u ∘ w) (p.val : Filter ℕ)) _
    rw [tendsto_map'_iff]
    exact tendsto_const_nhds.congr (fun i ↦ (h0 i).symm)
  change Tendsto f (map (v ∘ w) (p.val : Filter ℕ)) _
  rw [tendsto_map'_iff]
  exact tendsto_const_nhds.congr (fun i ↦ (h1 i).symm)

variable {H' : Set R} {K' : Type} [TopologicalSpace K'] {q' : BetaNatRemainder → K'}
    {f g : ℕ → ℕ}

private theorem projections {E : R} (he : IsFinitaryEntourage E) :
    Tendsto (fun a : E ↦ a.val.1) cofinite cofinite ∧
    Tendsto (fun a : E ↦ a.val.2) cofinite cofinite := by
  obtain ⟨_, h⟩ := he
  constructor
  · refine Tendsto.cofinite_of_finite_preimage_singleton fun n ↦ Set.finite_coe_iff.mpr ?_
    refine Set.Finite.of_finite_image (f := fun a : E ↦ a.val.2) ((h n).1.subset ?_) ?_
    · rintro _ ⟨x, hx, rfl⟩
      change x.val.1 = n at hx
      change (n, x.val.2) ∈ E
      rw [← hx]
      exact x.property
    intro x hx y hy hxy
    change x.val.1 = n at hx
    change y.val.1 = n at hy
    exact Subtype.ext (Prod.ext (hx.trans hy.symm) hxy)
  refine Tendsto.cofinite_of_finite_preimage_singleton fun n ↦ Set.finite_coe_iff.mpr ?_
  refine Set.Finite.of_finite_image (f := fun a : E ↦ a.val.1) ((h n).2.2.1.subset ?_) ?_
  · rintro _ ⟨x, hx, rfl⟩
    change x.val.2 = n at hx
    change (x.val.1, n) ∈ E
    rw [← hx]
    exact x.property
  intro x hx y hy hxy
  change x.val.2 = n at hx
  change y.val.2 = n at hy
  exact Subtype.ext (Prod.ext hxy (hx.trans hy.symm))

private def lifts (q : BetaNatRemainder → K) (q' : BetaNatRemainder → K') (h : K → K')
    (f : ℕ → ℕ) :=
  ∀ p p' : BetaNatRemainder, p'.val = p.val.map f → h (q p) = q' p'

include hf in
private theorem uniform (hq : IsHigsonCoronaMap H K q) (hf' : IsFinitaryCoarseNat H')
    (hm' : IsMetrizableCoarseNat H') (hq' : IsHigsonCoronaMap H' K' q')
    (h : K → K') (ht : Tendsto f cofinite cofinite) (hl : lifts q q' h f) :
    ∀ E ∈ H, {p : ℕ × ℕ | ∃ x y, (x, y) ∈ E ∧ p = (f x, f y)} ∈ H' := by
  intro E he
  obtain ⟨hx, hy⟩ := projections (hf.2 E he)
  refine hf'.1.2.1 _ (detect hf' hm' hq' (ht.comp hx) (ht.comp hy) ?_) _ ?_
  · intro w hw p
    change q' (push p _ (ht.comp (hx.comp hw.tendsto_cofinite))) =
      q' (push p _ (ht.comp (hy.comp hw.tendsto_cofinite)))
    rw [push_comp _ (hx.comp hw.tendsto_cofinite) ht,
      push_comp _ (hy.comp hw.tendsto_cofinite) ht, ← hl _ _ rfl, ← hl _ _ rfl]
    exact congrArg h (agree hf hq p _ _ he fun n ↦ (w n).property)
  rintro _ ⟨x, y, hxy, rfl⟩
  exact ⟨⟨(x, y), hxy⟩, rfl⟩

include hf in
private theorem close (hm : IsMetrizableCoarseNat H) (hq : IsHigsonCoronaMap H K q)
    (h : K ≃ₜ K') (ht : Tendsto f cofinite cofinite) (hl : lifts q q' h f)
    (ht' : Tendsto g cofinite cofinite) (hl' : lifts q' q h.symm g) :
    {p : ℕ × ℕ | ∃ x, p = (g (f x), x)} ∈ H := by
  refine hf.1.2.1 _ (detect hf hm hq (ht'.comp ht) (tendsto_id (α := ℕ)) ?_) _ ?_
  · intro w hw p
    change q (push p _ (ht'.comp (ht.comp hw.tendsto_cofinite))) = q (push p w hw.tendsto_cofinite)
    rw [push_comp _ (ht.comp hw.tendsto_cofinite) ht',
      push_comp _ hw.tendsto_cofinite ht, ← hl' _ _ rfl, ← hl _ _ rfl,
      h.symm_apply_apply]
  rintro _ ⟨x, rfl⟩
  exact ⟨x, rfl⟩


/-- Every homeomorphism of the indicated Higson coronas has a lift to a
finite-to-one function, with no uniformity or inverse requirement. -/
@[expose] public def FiniteLift : Prop :=
  ∀ (H H' : Set (Set (ℕ × ℕ))) (K K' : Type) [TopologicalSpace K] [TopologicalSpace K']
    (q : BetaNatRemainder → K) (q' : BetaNatRemainder → K') (h : K ≃ₜ K'),
    IsFinitaryCoarseNat H → IsMetrizableCoarseNat H →
    IsFinitaryCoarseNat H' → IsMetrizableCoarseNat H' →
    IsHigsonCoronaMap H K q → IsHigsonCoronaMap H' K' q' →
    ∃ f : ℕ → ℕ, Tendsto f cofinite cofinite ∧
      ∀ p p' : BetaNatRemainder, p'.val = p.val.map f → h (q p) = q' p'

/-- The induction question is equivalent to the existence of finite-to-one lifts. -/
public theorem iff_finiteLift :
    BanakhProtasovHigsonCoronaHomeoInducedByCoarseEquiv ↔ FiniteLift := by
  constructor
  · intro h H H' K K' _ _ q q' e hf hm hf' hm' hq hq'
    obtain ⟨f, g, _, _, hgf, _, hl⟩ := h H H' K K' q q' e hf hm hf' hm' hq hq'
    refine ⟨f, Tendsto.cofinite_of_finite_preimage_singleton ?_, hl⟩
    intro n
    obtain ⟨_, h⟩ := hf.2 _ hgf
    refine Set.finite_coe_iff.mpr (((h (g n)).1).subset ?_)
    intro x hx
    change f x = n at hx
    exact ⟨x, by rw [hx]⟩
  intro h H H' K K' _ _ q q' e hf hm hf' hm' hq hq'
  obtain ⟨f, ht, hl⟩ := h H H' K K' q q' e hf hm hf' hm' hq hq'
  obtain ⟨g, ht', hl'⟩ := h H' H K' K q' q e.symm hf' hm' hf hm hq' hq
  exact ⟨f, g, uniform hf hq hf' hm' hq' e ht hl, uniform hf' hq' hf hm hq e.symm ht' hl',
    close hf hm hq e ht hl ht' hl', close hf' hm' hq' e.symm ht' hl' ht hl, hl⟩

/-- The finite-to-one lifting assertion also implies the rigidity question. -/
public theorem rigidity_of_finiteLift (h : FiniteLift) :
    BanakhProtasovHomeoHigsonCoronasCoarseEquivConsistent := by
  rintro H H' K K' _ _ q q' hf hm hf' hm' hq hq' ⟨e⟩
  obtain ⟨f, g, hu, hu', hc, hc', _⟩ :=
    iff_finiteLift.mpr h H H' K K' q q' e hf hm hf' hm' hq hq'
  exact ⟨f, g, hu, hu', hc, hc'⟩

open Solutions.OcaTrivial Solutions.OcaTrivial.PN Solutions.OcaTrivial.FinalCore

private theorem parts {Φ : Set ℕ → Set ℕ} (ho : SetTheory.OCA) (hH : LiftedHom Φ) :
    ∃ g : ℕ → Set ℕ, (∀ m, (g m).Finite) ∧ (∀ X, (addMap g X \ Φ X).Finite) ∧
      ∀ D : Set ℕ, D.Infinite → ∃ B ⊆ D, B.Infinite ∧ (Φ B \ addMap g B).Finite := by
  classical
  have hS : OCASharp := ocaSharp_of_ocat (SetTheory.ocat_of_oca ho)
  have hT : StepI.TreeProp Φ := fun 𝒥 ↦ tree_branch_mem_Jsigma hS hH 𝒥
  have hP : StepI.PartitionProp Φ := fun A hd hX ↦ mem_Jcont_of_Jsigma_partition hH A hd hX
  have hmeet : ∀ 𝒥 : PerfectTL, ∃ f, 𝒥.branch f ∈ Jca Φ :=
    fun 𝒥 ↦ (StepI.Jcont_meets_perfect hH hT hP 𝒥).imp fun _ hf ↦ Jcont_subset_Jca hH hf
  have hnm : ¬ IsMeagre (Jca Φ) :=
    fun hm ↦ StepI.not_isMeagre_Jcont hH hT hP (hm.mono (Jcont_subset_Jca hH))
  have hInf : InfSubsetLemma :=
    fun H hH' hm D hD ↦ exists_infinite_subset_mem H hH' hm hD
  obtain ⟨Xn, N, k, h, hXJ, hXnm, hXb⟩ :=
    exists_tail_selector ((selector_dichotomy hS _).resolve_right (not_selAlt2 hmeet)) hnm
  have hJh : ∀ X ∈ Jca Φ, ∀ Y ⊆ X, Y ∈ Jca Φ := fun X hX Y hY => jca_hered hX hY
  -- the selector agrees with every local lifting off a finite set
  have hD : ∀ A ∈ Jca Φ, {m | m ∈ A ∧ k ≤ m ∧ h m ≠ gw Φ A m}.Finite := by
    intro A hA
    by_contra hinf
    have hhat : ∀ X ∈ {B | ∃ C ∈ Xn, B ⊆ C}, ∀ Y ⊆ X, Y ∈ {B | ∃ C ∈ Xn, B ⊆ C} :=
      fun X hX Y hY => by obtain ⟨C, hC, hXC⟩ := hX; exact ⟨C, hC, hY.trans hXC⟩
    have hnm' : ¬ IsMeagre {B | ∃ C ∈ Xn, B ⊆ C} := fun hm =>
      hXnm (hm.mono fun C hC => (show ∃ D ∈ Xn, C ⊆ D from ⟨C, hC, subset_rfl⟩))
    obtain ⟨B, hBD, hBinf, hBhat⟩ := hInf _ hhat hnm' _ hinf
    obtain ⟨C, hC, hBC⟩ := hBhat
    refine hBinf (((coherence hA (hXJ hC)).union
      (finite_of_card_le (hXb C hC))).subset fun m hm => ?_)
    obtain ⟨hmA, hkm, hne⟩ := hBD hm
    by_cases he : gw Φ A m = gw Φ C m
    · right; exact ⟨mem_Ici.mpr hkm, hBC hm, by simpa only [← he, ne_eq] using hne⟩
    · left; exact ⟨hmA, hBC hm, he⟩
  set h' : ℕ → Set ℕ := fun m => if k ≤ m ∧ (h m).Finite then h m else ∅ with hh'
  have hh'f : ∀ m, (h' m).Finite := fun m => by
    simp only [hh']; split_ifs with hc; exacts [hc.2, finite_empty]
  have hE : ∀ A ∈ Jca Φ, {m | m ∈ A ∧ h' m ≠ gw Φ A m}.Finite := by
    intro A hA
    refine ((finite_Iio k).union (hD A hA)).subset fun m ⟨hmA, hne⟩ => ?_
    by_cases hkm : k ≤ m
    · right
      refine ⟨hmA, hkm, fun he => hne ?_⟩
      have hf : (h m).Finite := he ▸ (gw_spec hA).1 m
      simp only [hh', show k ≤ m ∧ (h m).Finite from ⟨hkm, hf⟩]
      exact he
    · left; exact not_le.mp hkm
  have hlift : ∀ A ∈ Jca Φ, ∀ B ⊆ A, addMap h' B =* Φ B := by
    intro A hA B hB
    refine AlmostEq.trans ?_ ((gw_spec hA).2.2.2 B hB)
    refine Set.Finite.subset ?_ (symmDiff_addMap_subset h' (gw Φ A) B)
    refine Set.Finite.biUnion (s := {m | m ∈ B ∧ h' m ≠ gw Φ A m})
      ((hE A hA).subset fun m hm => ⟨hB hm.1, hm.2⟩) fun m _ => ?_
    exact (hh'f m).union ((gw_spec hA).1 m)
  -- (b) the lifting does not overshoot
  have hb : ∀ X, (addMap h' X \ Φ X).Finite := by
    intro X
    by_contra hinf
    set M := {m | m ∈ X ∧ ¬ h' m ⊆ Φ X}
    have hMinf : M.Infinite := by
      intro hMf
      refine hinf ((hMf.biUnion fun m _ => hh'f m).subset fun x hx => ?_)
      obtain ⟨hx1, hx2⟩ := hx
      simp only [addMap, mem_iUnion, exists_prop] at hx1
      obtain ⟨m, hmX, hxm⟩ := hx1
      exact mem_biUnion (show m ∈ M from ⟨hmX, fun hs => hx2 (hs hxm)⟩) hxm
    obtain ⟨B, hBM, hBinf, hBJ⟩ := hInf _ hJh hnm M hMinf
    have hfin : (addMap h' B \ Φ X).Finite := by
      refine (Set.Finite.union (hlift B hBJ B subset_rfl)
        (LiftedHom.diff_finite_of_subset hH fun m hm => (hBM hm).1)).subset fun x ⟨hx1, hx2⟩ => ?_
      by_cases hxB : x ∈ Φ B
      · exact Or.inr ⟨hxB, hx2⟩
      · exact Or.inl (Or.inl ⟨hx1, hxB⟩)
    have hpick : ∀ m ∈ B, ∃ x ∈ h' m, x ∉ Φ X := fun m hm => by
      have := (hBM hm).2; rw [Set.not_subset] at this; exact this
    choose! x hxh hxn using hpick
    have hinj : InjOn x (B \ {m | m ∈ B ∧ h' m ≠ gw Φ B m}) := by
      intro m hm m' hm' he
      by_contra hne
      have e1 : h' m = gw Φ B m := by by_contra c; exact hm.2 ⟨hm.1, c⟩
      have e2 : h' m' = gw Φ B m' := by by_contra c; exact hm'.2 ⟨hm'.1, c⟩
      have h1 := hxh m hm.1
      have h2 := hxh m' hm'.1
      rw [e1] at h1; rw [e2, ← he] at h2
      exact Set.disjoint_left.mp ((gw_spec hBJ).2.2.1 hne) h1 h2
    refine ((hBinf.sdiff (hE B hBJ)).image hinj) (hfin.subset ?_)
    rintro _ ⟨m, hm, rfl⟩
    exact ⟨mem_biUnion hm.1 (hxh m hm.1), hxn m hm.1⟩
  refine ⟨h', hh'f, hb, fun D hD ↦ ?_⟩
  obtain ⟨B, hs, hi, hj⟩ := hInf _ hJh hnm D hD
  exact ⟨B, hs, hi, (almostEq_iff.mp (hlift B hj B subset_rfl)).2⟩

private theorem liftedHom {Φ : Set ℕ → Set ℕ} {e : BetaNatRemainder → BetaNatRemainder}
    (he : ∀ S, star (Φ S) = e ⁻¹' star S) : LiftedHom Φ where
  union X Y := by
    rw [← Stone.star_eq_star_iff]
    simp only [Stone.star_union, he, preimage_union]
  inter X Y := by
    rw [← Stone.star_eq_star_iff]
    simp only [Stone.star_inter, he, preimage_inter]
  compl X := by
    rw [← Stone.star_eq_star_iff]
    simp only [Stone.star_diff, Stone.star_compl, he, Stone.star_univ, preimage_compl,
      preimage_univ]
    exact compl_eq_univ_sdiff _
  finite X hX := by
    rw [← Stone.star_eq_empty_iff, he, Stone.star_eq_empty_of_finite hX, preimage_empty]

/-- Under OCA a continuous self-map of ℕ* is induced by a finite-to-one
map on a clopen set, and the image of its complement has empty interior. -/
public theorem decomposition (ho : SetTheory.OCA) {e : BetaNatRemainder → BetaNatRemainder}
    (he : Continuous e) :
    ∃ (D : Set ℕ) (f : ℕ → ℕ), Tendsto f cofinite cofinite ∧
      (∀ p ∈ star D, (e p).val = p.val.map f) ∧ interior (e '' (star D)ᶜ) = ∅ := by
  classical
  choose Φ hΦ using fun S ↦ Stone.exists_star_eq_of_isClopen ((Stone.isClopen_star S).preimage he)
  obtain ⟨g, hg, hs, hb⟩ := parts ho (liftedHom hΦ)
  let D := addMap g univ
  have hD (x : ℕ) (hx : x ∈ D) : ∃ m, x ∈ g m := by
    obtain ⟨m, _, hm⟩ := mem_iUnion₂.mp hx
    exact ⟨m, hm⟩
  let f (x : ℕ) := if hx : x ∈ D then (hD x hx).choose else x
  have hf (x : ℕ) (hx : x ∈ D) : x ∈ g (f x) := by
    rw [show f x = _ from dite_eq_left hx]
    exact (hD x hx).choose_spec
  refine ⟨D, f, Tendsto.cofinite_of_finite_preimage_singleton fun m ↦ ?_, ?_, ?_⟩
  · refine finite_coe_iff.mpr (((hg m).insert m).subset ?_)
    intro x hx
    change f x = m at hx
    rw [← hx]
    by_cases hd : x ∈ D
    · exact .inr (hf x hd)
    exact .inl (by simp [f, hd])
  · intro p hp
    refine Ultrafilter.coe_le_coe.mp ?_
    · intro S hS
      change f ⁻¹' S ∈ p.val at hS
      have hA : addMap g S ∈ p.val := mem_of_superset (inter_mem (Stone.mem_star.mp hp) hS)
        fun x hx ↦ mem_iUnion₂.mpr ⟨f x, hx.2, hf x hx.1⟩
      have hB := Stone.star_subset_iff.mpr (hs S) (show p ∈ star (addMap g S) from hA)
      rw [hΦ S] at hB
      exact hB
  · rw [← not_nonempty_iff_eq_empty]
    rintro ⟨u, hu⟩
    obtain ⟨A, ha, has⟩ := RemainderStars.exists_star_subset isOpen_interior hu
    obtain ⟨B, hba, hi, hfin⟩ := hb A (RemainderStars.infinite_of_mem ha)
    obtain ⟨v, hv⟩ := Stone.exists_of_infinite hi
    obtain ⟨p, hp, rfl⟩ := interior_subset (has (show v ∈ RemainderStars.star A from
      mem_of_superset hv hba))
    have hv' : p ∈ star (Φ B) := by rw [hΦ]; exact hv
    have hw := Stone.star_subset_iff.mpr hfin hv'
    exact hp (mem_of_superset hw (fun x hx ↦ by
      obtain ⟨m, _, hm⟩ := mem_iUnion₂.mp hx
      exact mem_iUnion₂.mpr ⟨m, trivial, hm⟩))

include hf in
private theorem near_dense (hq : IsHigsonCoronaMap H K q)
    {O : Set K} (ho : IsOpen O) {D : Set ℕ} (hd : O ⊆ q '' star D)
    (p : BetaNatRemainder) (hp : q p ∈ O) : ∃ n, near b D n ∈ p.val := by
  obtain ⟨B, hb, hs⟩ := RemainderStars.exists_star_subset (ho.preimage hq.2.2.1) hp
  by_contra! hh
  have hi (n : ℕ) : (B ∩ (near b D n)ᶜ ∩ (Iic n)ᶜ).Nonempty :=
    (RemainderStars.infinite_of_mem (u := p)
      (inter_mem (inter_mem hb (Ultrafilter.compl_mem_iff_notMem.mpr (hh n)))
        (p.property (finite_Iic n).compl_mem_cofinite))).nonempty
  choose u hu using hi
  have hr : (range u).Infinite := by
    intro hr
    obtain ⟨n, hn⟩ := hr.bddAbove
    exact (hu n).2 (hn (mem_range_self n))
  obtain ⟨w, hw⟩ := Stone.exists_of_infinite hr
  obtain ⟨r, hr, he⟩ := hd (hs (show w ∈ RemainderStars.star B from
    mem_of_superset hw (range_subset_iff.mpr fun n ↦ (hu n).1.1)))
  have hh' (n i : ℕ) (hni : n ≤ i) : u i ∉ near b D n := by
    rintro ⟨z, hz, hzi⟩
    exact (hu i).1.2 ⟨z, hz, b.mono hni hzi⟩
  have hdis : Disjoint D (range u) := by
    rw [disjoint_left]
    rintro _ hx ⟨i, rfl⟩
    apply hh' 0 i (Nat.zero_le i)
    exact ⟨u i, hx, b.start.symm ▸ (show (u i, u i) ∈ diag from rfl)⟩
  have hfin (n) : (near b D n ∩ near b (range u) n).Finite := by
    refine (finite_near b hf ((finite_Iic n).image u) n).subset ?_
    rintro z ⟨⟨a, ha, haz⟩, _, ⟨i, rfl⟩, hiz⟩
    have hm : (a, u i) ∈ b.D (n+1) := b.mul n ⟨z, haz, b.flip _ _ _ hiz⟩
    exact ⟨_, ⟨i, show i ≤ n from le_of_not_gt fun h ↦ hh' _ _ h ⟨a, ha, hm⟩, rfl⟩, hiz⟩
  obtain ⟨f, hslow, h0, h1⟩ := separator b hf (RemainderStars.infinite_of_mem
    (u := r) hr).nonempty (range_nonempty u) hdis hfin
  exact zero_ne_one ((hq.2.2.2.2 r w).mp he f hslow 0 1
    (tendsto_const_nhds.congr' (mem_of_superset hr fun x hx ↦ (h0 x hx).symm))
    (tendsto_const_nhds.congr' (mem_of_superset hw fun x hx ↦ (h1 x hx).symm)))

include hf in
private theorem move_near (hq : IsHigsonCoronaMap H K q)
    (D : Set ℕ) (n : ℕ) :
    ∃ r : ℕ → ℕ, Tendsto r cofinite cofinite ∧
      ∀ p : BetaNatRemainder, near b D n ∈ p.val →
      D ∈ p.val.map r ∧ ∀ p' : BetaNatRemainder, p'.val = p.val.map r → q p = q p' := by
  classical
  have hh (x : ℕ) : ∃ y, (x, y) ∈ b.D n ∧ (x ∈ near b D n → y ∈ D) := by
    by_cases h : x ∈ near b D n
    · obtain ⟨y, hy, he⟩ := h
      exact ⟨y, b.flip _ _ _ he, fun _ ↦ hy⟩
    exact ⟨x, b.mono (Nat.zero_le n) (b.start.symm ▸ (show (x, x) ∈ diag from rfl)),
      fun hx ↦ (h hx).elim⟩
  choose r he hr using hh
  have ht : Tendsto r cofinite cofinite := by
    obtain ⟨_, h⟩ := hf.2 _ (b.mem n)
    refine Tendsto.cofinite_of_finite_preimage_singleton fun m ↦ finite_coe_iff.mpr
      ((h m).2.2.1.subset fun x hx ↦ ?_)
    change r x = m at hx
    exact hx ▸ he x
  refine ⟨r, ht, fun p hp ↦ ⟨Ultrafilter.mem_map.mpr
    (mem_of_superset hp fun x hx ↦ hr x hx), fun p' hp' ↦ ?_⟩⟩
  have hi : push p id tendsto_id = p := Subtype.ext (Ultrafilter.map_id _)
  have ha : push p r ht = p' := Subtype.ext hp'.symm
  have h := agree hf hq p (tendsto_id (α := ℕ)) ht (b.mem n) he
  rwa [hi, ha] at h

/-- Under OCA, a continuous quasi-open map from an open portion of a
metrizable finitary Higson corona to ℕ* has a finite-to-one lift over each
compact subset of that portion. -/
public theorem lift_on_compact (ho : SetTheory.OCA) {H : Set (Set (ℕ × ℕ))}
    (hf : IsFinitaryCoarseNat H) (hm : IsMetrizableCoarseNat H) (hq : IsHigsonCoronaMap H K q)
    {O C : Set K} (hop : IsOpen O) (hc : IsCompact C) (hs : C ⊆ O)
    {e : K → BetaNatRemainder} (he : ContinuousOn e O)
    (hw : ∀ V ⊆ O, IsOpen V → V.Nonempty → (interior (e '' V)).Nonempty) :
    ∃ f : ℕ → ℕ, Tendsto f cofinite cofinite ∧
      ∀ p : BetaNatRemainder, q p ∈ C → (e (q p)).val = p.val.map f := by
  classical
  have := hq.2.1
  have hqc := hq.2.2.1
  have hk : IsCompact (q ⁻¹' C) := (hc.isClosed.preimage hqc).isCompact
  choose! A ha hb using fun p (hp : p ∈ q ⁻¹' C) ↦
    RemainderStars.exists_star_subset (hop.preimage hqc) (show p ∈ q ⁻¹' O from hs hp)
  obtain ⟨t, ht, hcover⟩ := hk.elim_nhds_subcover (fun p ↦ star (A p))
    fun p hp ↦ (Stone.isClopen_star _).isOpen.mem_nhds (ha p hp)
  let U := ⋃ p ∈ t, star (A p)
  have hu : IsClopen U := isClopen_biUnion_finset fun _ _ ↦ Stone.isClopen_star _
  have huo : U ⊆ q ⁻¹' O := iUnion₂_subset fun p hp ↦ hb p (ht p hp)
  let a := U.piecewise (e ∘ q) id
  have hac : Continuous a := continuous_piecewise (by simp [hu.frontier_eq])
    (he.comp hqc.continuousOn (show MapsTo q (closure U) O from
      hu.isClosed.closure_subset_iff.mpr subset_rfl |>.trans huo)) continuous_id.continuousOn
  obtain ⟨D, g, hg, hD, hd⟩ := decomposition ho hac
  let P := (q '' Uᶜ)ᶜ
  have hp : IsOpen P := (hu.isOpen.isClosed_compl.isCompact.image hqc).isClosed.isOpen_compl
  have hpu (p) (h : q p ∈ P) : p ∈ U := of_not_not fun hh ↦ h ⟨p, hh, rfl⟩
  have hpc : C ⊆ P := by
    rintro _ hz ⟨p, hp, rfl⟩
    exact hp (hcover hz)
  have hpd : P ⊆ q '' star D := by
    let V := P ∩ (q '' star D)ᶜ
    have hv : IsOpen V := hp.inter
      ((Stone.isClopen_star D).isClosed.isCompact.image hqc).isClosed.isOpen_compl
    have hvo : V ⊆ O := by
      intro x hx
      obtain ⟨p, rfl⟩ := hq.2.2.2.1 x
      exact huo (hpu p hx.1)
    intro z hz
    by_contra hn
    have hv' : e '' V ⊆ a '' (star D)ᶜ := by
      rintro _ ⟨x, hx, rfl⟩
      obtain ⟨p, rfl⟩ := hq.2.2.2.1 x
      exact ⟨p, fun hh ↦ hx.2 ⟨p, hh, rfl⟩, piecewise_eq_of_mem _ _ _ (hpu p hx.1)⟩
    exact (hw V hvo hv ⟨z, hz, hn⟩).ne_empty
      (subset_empty_iff.mp ((interior_mono hv').trans hd.subset))
  obtain ⟨b⟩ := base hf hm
  have hmono : Monotone fun n ↦ star (near b D n) := by
    intro i j hij p hp
    refine mem_of_superset (Stone.mem_star.mp hp) ?_
    rintro x ⟨y, hy, hxy⟩
    exact ⟨y, hy, b.mono hij hxy⟩
  obtain ⟨n, hn⟩ := hk.elim_directed_cover _ (fun n ↦ (Stone.isClopen_star _).isOpen)
    (fun p hh ↦ mem_iUnion.mpr (near_dense b hf hq hp hpd p (hpc hh))) hmono.directed_le
  obtain ⟨r, hr, hr'⟩ := move_near b hf hq D n
  refine ⟨g ∘ r, hg.comp hr, fun p hh ↦ ?_⟩
  obtain ⟨hm, heq⟩ := hr' p (hn hh)
  have heq' := heq (push p r hr) rfl
  have hh' : push p r hr ∈ U := hpu _ (heq' ▸ hpc hh)
  have h := hD (push p r hr) hm
  rw [show a (push p r hr) = e (q (push p r hr)) from piecewise_eq_of_mem _ _ _ hh',
    ← heq'] at h
  exact h.trans (Ultrafilter.map_map _ _ _)

private theorem lift_inverse {e : K ≃ₜ BetaNatRemainder}
    (hq : IsHigsonCoronaMap H K q)
    (hl : ∀ p, (e (q p)).val = p.val.map f) :
    ∃ g : ℕ → ℕ, Tendsto g cofinite cofinite ∧
      ∀ p p' : BetaNatRemainder, p'.val = p.val.map g → e.symm p = q p' := by
  classical
  have hfin : (range f)ᶜ.Finite := by
    by_contra hi
    obtain ⟨v, hv⟩ := Stone.exists_of_infinite hi
    obtain ⟨p, hp⟩ := hq.2.2.2.1 (e.symm v)
    have hh := hl p
    rw [hp, e.apply_symm_apply] at hh
    rw [hh, Ultrafilter.mem_map] at hv
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hv
    exact hx (mem_range_self x)
  choose! r hr using fun x (hx : x ∈ range f) ↦ hx
  let g (x : ℕ) := if x ∈ range f then r x else x
  have hg (x) (hx : x ∈ range f) : f (g x) = x := by simpa only [g, ite_eq_left hx] using hr x hx
  refine ⟨g, Tendsto.cofinite_of_finite_preimage_singleton fun y ↦ ?_, fun p p' he ↦ ?_⟩
  · refine finite_coe_iff.mpr ((hfin.insert (f y)).subset ?_)
    intro x hx
    change g x = y at hx
    by_cases hm : x ∈ range f
    · exact .inl ((hg x hm).symm.trans (congrArg f hx))
    exact .inr hm
  · apply e.injective
    rw [e.apply_symm_apply]
    apply Subtype.ext
    rw [hl, he, Ultrafilter.map_map]
    have hm : (f ∘ g) =ᶠ[(p.val : Filter ℕ)] id :=
      mem_of_superset (RemainderStars.cofinite_mem (u := p) hfin) hg
    exact Ultrafilter.coe_injective (by
      change (p.val : Filter ℕ) = map (f ∘ g) (p.val : Filter ℕ)
      rw [map_congr hm, map_id])

private theorem lift_to_remainder (ho : SetTheory.OCA)
    (hf : IsFinitaryCoarseNat H) (hm : IsMetrizableCoarseNat H)
    (hq : IsHigsonCoronaMap H K q) (e : K ≃ₜ BetaNatRemainder) :
    ∃ f g : ℕ → ℕ, Tendsto f cofinite cofinite ∧ Tendsto g cofinite cofinite ∧
      (∀ p, (e (q p)).val = p.val.map f) ∧
      (∀ p p' : BetaNatRemainder, p'.val = p.val.map g → e.symm p = q p') := by
  have := hq.1
  obtain ⟨f, ht, hf⟩ := lift_on_compact ho hf hm hq isOpen_univ isCompact_univ subset_rfl
    e.continuous.continuousOn (fun V _ hv hn ↦
      (e.isOpenMap _ hv).interior_eq.symm ▸ hn.image e)
  obtain ⟨g, hg, he⟩ := lift_inverse (e := e) hq fun p ↦ hf p trivial
  exact ⟨f, g, ht, hg, fun p ↦ hf p trivial, he⟩

/-- For a Higson corona homeomorphic to the Stone–Čech remainder, the full
induction assertion holds under OCA. The other coarse space is arbitrary. -/
public theorem induced_of_remainder (ho : SetTheory.OCA)
    {H H' : Set (Set (ℕ × ℕ))} (h : K ≃ₜ K')
    (hf : IsFinitaryCoarseNat H) (hm : IsMetrizableCoarseNat H)
    (hf' : IsFinitaryCoarseNat H') (hm' : IsMetrizableCoarseNat H')
    (hq : IsHigsonCoronaMap H K q) (hq' : IsHigsonCoronaMap H' K' q')
    (e : K ≃ₜ BetaNatRemainder) :
    ∃ f g : ℕ → ℕ,
      (∀ E ∈ H, {p : ℕ × ℕ | ∃ x y, (x, y) ∈ E ∧ p = (f x, f y)} ∈ H') ∧
      (∀ E ∈ H', {p : ℕ × ℕ | ∃ x y, (x, y) ∈ E ∧ p = (g x, g y)} ∈ H) ∧
      ({p : ℕ × ℕ | ∃ x, p = (g (f x), x)} ∈ H) ∧
      ({p : ℕ × ℕ | ∃ y, p = (f (g y), y)} ∈ H') ∧
      ∀ p p' : BetaNatRemainder, p'.val = p.val.map f → h (q p) = q' p' := by
  obtain ⟨u, v, hu, hv, hu', hv'⟩ := lift_to_remainder ho hf hm hq e
  obtain ⟨w, z, hw, hz, hw', hz'⟩ := lift_to_remainder ho hf' hm' hq' (h.symm.trans e)
  have h1 : lifts q q' h (z ∘ u) := by
    intro p p' hp
    have he := hz' (e (q p)) p' (by rw [hu', Ultrafilter.map_map, hp])
    simpa using he
  have h2 : lifts q' q h.symm (v ∘ w) := by
    intro p p' hp
    have he := hv' ((h.symm.trans e) (q' p)) p' (by rw [hw', Ultrafilter.map_map, hp])
    simpa using he
  exact ⟨_, _, uniform hf hq hf' hm' hq' h (hz.comp hu) h1,
    uniform hf' hq' hf hm hq h.symm (hv.comp hw) h2,
    close hf hm hq h (hz.comp hu) h1 (hv.comp hw) h2,
    close hf' hm' hq' h.symm (hv.comp hw) h2 (hz.comp hu) h1, h1⟩

/-- Under OCA, among metrizable finitary coarse structures, having the
remainder ℕ* as Higson corona forces coarse equivalence with the least one. -/
public theorem rigidity_of_remainder (ho : SetTheory.OCA)
    {H : Set (Set (ℕ × ℕ))} (hf : IsFinitaryCoarseNat H) (hm : IsMetrizableCoarseNat H)
    (hq : IsHigsonCoronaMap H K q) (e : K ≃ₜ BetaNatRemainder) :
    AreCoarselyEquivNat H CoronaCH.leastCoarse := by
  obtain ⟨f, g, h₁, h₂, h₃, h₄, _⟩ := induced_of_remainder ho e hf hm
    CoronaCH.isFinitary_leastCoarse CoronaCH.isMetrizable_leastCoarse hq
    CoronaCH.isHigsonCoronaMap_id e
  exact ⟨f, g, h₁, h₂, h₃, h₄⟩

namespace Marker

/- A sequence assigns to each block a centre and a scale. The scale must
tend to infinity. A mark assigns a set of candidate points to each block
for each such sequence. -/

private abbrev Lab := ℕ × ℕ
private abbrev Seq := {u : ℕ → Lab // Tendsto (Prod.snd ∘ u) atTop atTop}
private abbrev Mark := Seq → ℕ → Set ℕ
private abbrev Data := Lab × Set ℕ × Set ℕ
private abbrev Code := Finset (ℕ × Lab × ℕ)

private def Extends (L M : Mark) : Prop :=
  ∀ u v : Seq, ∀ᶠ n in atTop,
    (u.val n).1 = (v.val n).1 → (u.val n).2 ≤ (v.val n).2 → L u n ⊆ M v n

private def Hits (a : Lab) (y : ℕ) (p q : Data) : Prop :=
  p.1 = a ∧ q.1.1 = a.1 ∧ a.2 ≤ q.1.2 ∧ y ∈ p.2.1 ∧ y ∉ q.2.2

private def Clash (a : Lab) (y : ℕ) (p q : Data) : Prop :=
  Hits a y p q ∨ Hits a y q p

private def bad (j : ℕ) (p q : Data) : Prop :=
  ∃ a y, j ≤ a.2 ∧ Clash a y p q

private def obs (L U : Mark) (s : Seq) (n : ℕ) : Data := (s.val n, L s n, U s n)

private def decode (k : ℕ) : Code := (Encodable.decode k).getD ∅

private abbrev inds (c : Code) := c.image Prod.fst

variable (L M U : Mark)

private def edge (j k : ℕ) : Set (range (obs L U) × range (obs L U)) :=
  {p | selN j ≤ (inds (decode k)).card ∧
    ∀ t ∈ decode k, j ≤ t.2.1.2 ∧ Clash t.2.1 t.2.2 (p.1.val t.1) (p.2.val t.1)}

private theorem open_edge (j k : ℕ) : IsOpen (edge L U j k) := by
  rw [isOpen_iff_mem_nhds]
  intro p hp
  have hv (t : ℕ × Lab × ℕ) (ht : t ∈ decode k) :
      ∀ᶠ r in 𝓝 p, j ≤ t.2.1.2 ∧ Clash t.2.1 t.2.2 (r.1.val t.1) (r.2.val t.1) := by
    let ev := fun x : range (obs L U) ↦ x.val t.1
    have hc : Continuous ev := (continuous_apply _).comp continuous_subtypeVal
    have aux {a : Lab} {y : ℕ} (x z : range (obs L U))
        (h : Hits a y (ev x) (ev z)) :
        ∀ᶠ r in 𝓝 x ×ˢ 𝓝 z, Hits a y (ev r.1) (ev r.2) := by
      have hc' : Continuous fun u ↦ (ev u).1 := hc.fst
      have hs : IsOpen {s : Set ℕ | y ∈ s} := (isClopen_mem y).isOpen
      have hs' : IsOpen {s : Set ℕ | y ∉ s} := (isClopen_mem y).isClosed.isOpen_compl
      have h1 : ∀ᶠ u in 𝓝 x, (ev u).1 = a ∧ y ∈ (ev u).2.1 :=
        inter_mem ((isOpen_discrete ({a} : Set Lab)).preimage hc' |>.mem_nhds h.1)
          ((hs.preimage hc.snd.fst).mem_nhds h.2.2.2.1)
      have h2 : ∀ᶠ u in 𝓝 z, (ev u).1 = (ev z).1 ∧ y ∉ (ev u).2.2 :=
        inter_mem ((isOpen_discrete ({(ev z).1} : Set Lab)).preimage hc' |>.mem_nhds rfl)
          ((hs'.preimage hc.snd.snd).mem_nhds h.2.2.2.2)
      exact (h1.prod_mk h2).mono fun _ hr ↦
        ⟨hr.1.1, hr.2.1.symm ▸ h.2.1, hr.2.1.symm ▸ h.2.2.1, hr.1.2, hr.2.2⟩
    obtain ⟨hj, h | h⟩ := hp.2 t ht
    · rw [nhds_prod_eq]
      exact (aux _ _ h).mono fun r hr ↦ ⟨hj, .inl hr⟩
    have h' := aux _ _ h
    rw [← nhds_prod_eq] at h'
    exact (continuous_swap.continuousAt.tendsto.eventually h').mono fun r hr ↦ ⟨hj, .inr hr⟩
  exact ((((decode k).finite_toSet.eventually_all).mpr hv)).mono fun r hr ↦ ⟨hp.1, hr⟩

private theorem no_tree (h1 : Extends L M) (h2 : Extends M U)
    {Z : Set (ℕ → Bool)} (f : (ℕ → Bool) → range (obs L U))
    (ρ : List Bool → ℕ) (hz : ¬ Z.Countable)
    (h : ∀ a ∈ Z, ∀ b ∈ Z, a ≠ b →
      (f a, f b) ∈ edge L U (delta a b) (ρ (pref a (delta a b)))) : False := by
  classical
  -- Choose a distinct conflicting coordinate at each branching node. The
  -- smaller labels there give one sequence with scales tending to infinity.
  choose u hu using fun a ↦ (f a).property
  let T := {s | ∃ a ∈ Z, ∃ b ∈ Z, a ≠ b ∧ s = pref a (delta a b)}
  let A s := inds (decode (ρ s))
  obtain ⟨B, hb, hc, hd⟩ := exists_disjoint_subsets_tree T A (by
    rintro _ ⟨a, ha, b, hbb, hab, rfl⟩
    rw [length_pref]
    exact le_trans (by unfold selN; omega) (h a ha b hbb hab).1)
  have hw (s : T) : ∃ t ∈ decode (ρ s.val), t.1 ∈ B s.val ∧ s.val.length ≤ t.2.1.2 := by
    obtain ⟨n, hn⟩ := Finset.card_pos.mp (show 0 < (B s.val).card from
      (hc _ s.property).symm ▸ (by positivity : 0 < 2 ^ s.val.length))
    obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp (hb _ hn)
    refine ⟨t, ht, hn, ?_⟩
    obtain ⟨s, hs⟩ := s
    obtain ⟨a, ha, b, hbb, hab, rfl⟩ := hs
    rw [length_pref]
    exact ((h a ha b hbb hab).2 t ht).1
  choose t ht ht' hlen using hw
  let k (s : T) := (t s).1
  have hk : Injective k := fun s r he ↦ Subtype.ext (of_not_not fun hn ↦
    Finset.disjoint_left.mp (hd hn) (ht' s) (show k s ∈ B r.val from he.symm ▸ ht' r))
  let v := extend k (fun s ↦ (t s).2.1) (fun n ↦ (0,n))
  have hv (s : T) : v (k s) = (t s).2.1 := hk.extend_apply _ _ _
  have hv' : Tendsto (Prod.snd ∘ v) atTop atTop := by
    apply tendsto_atTop.2
    intro m
    have hf : {s : T | s.val.length < m}.Finite :=
      (List.finite_length_lt Bool m).preimage Subtype.val_injective.injOn
    have he := (hf.image k).eventually_cofinite_notMem
    rw [Nat.cofinite_eq_atTop] at he
    filter_upwards [he, eventually_ge_atTop m] with n hn hm
    by_cases hnk : ∃ s, k s = n
    · obtain ⟨s, rfl⟩ := hnk
      rw [comp_apply, hv]
      exact le_trans (le_of_not_gt fun hlt ↦ hn ⟨s, hlt, rfl⟩) (hlen s)
    simpa only [v, extend, hnk, dite_false, comp_apply] using hm
  let r : Seq := ⟨v, hv'⟩
  have ex a := eventually_atTop.mp ((h1 (u a) r).and (h2 r (u a)))
  choose N hN using ex
  have big : ∃ m, {a ∈ Z | N a = m}.Infinite := by
    by_contra! hs
    have ht : (⋃ m, {a ∈ Z | N a = m}).Countable := countable_iUnion fun m ↦ (hs m).countable
    exact hz (ht.mono fun a ha ↦
      mem_iUnion_of_mem (N a) (show a ∈ {a ∈ Z | N a = N a} from ⟨ha, rfl⟩))
  obtain ⟨m, hm⟩ := big
  have fin : {s : T | k s < m}.Finite := (finite_Iio m).preimage hk.injOn
  obtain ⟨d, hd⟩ := (fin.image fun s ↦ s.val.length).bddAbove
  obtain ⟨a, ⟨ha, hma⟩, b, ⟨hb, hmb⟩, hab, he⟩ := hm.exists_ne_map_eq_of_mapsTo
    (f := fun a ↦ pref a (d+1)) (t := {l | l.length = d+1})
    (fun a _ ↦ length_pref a _) (List.finite_length_eq Bool _)
  let s : T := ⟨pref a (delta a b), a, ha, b, hb, hab, rfl⟩
  have hmk : m ≤ k s := by
    by_contra! hlt
    have hh : (pref a (delta a b)).length ≤ d := hd ⟨s, hlt, rfl⟩
    rw [length_pref] at hh
    exact Nat.not_succ_le_self d ((le_delta hab (pref_eq_pref_iff.mp he)).trans hh)
  have hbad := ((h a ha b hb hab).2 (t s) (ht s)).2
  change Clash _ _ ((f a).val (k s)) ((f b).val (k s)) at hbad
  rw [← hu, ← hu] at hbad
  have avoid i j (hi : N i = m) (hj : N j = m) :
      ¬ Hits (t s).2.1 (t s).2.2 (obs L U (u i) (k s)) (obs L U (u j) (k s)) := by
    rintro ⟨he, he', hle, hy, hn⟩
    have hi' : (u i).val (k s) = r.val (k s) := he.trans (hv s).symm
    apply hn
    apply (hN j _ (hj.symm ▸ hmk)).2
    · rw [show r.val (k s) = _ from hv s]
      exact he'.symm
    · rw [show r.val (k s) = _ from hv s]
      exact hle
    exact (hN i _ (hi.symm ▸ hmk)).1 (by rw [hi']) (by rw [hi']) hy
  exact hbad.elim (avoid a b hma hmb) (avoid b a hmb hma)

private theorem cover (ho : SetTheory.OCA) (h1 : Extends L M) (h2 : Extends M U)
    (hsub : ∀ s n, L s n ⊆ U s n) :
    ∃ C : ℕ → Set Seq, (∀ u, ∃ j, u ∈ C j) ∧ ∀ j, ∀ u ∈ C j, ∀ v ∈ C j,
      ∀ s : Finset ℕ, (∀ n ∈ s, bad j (obs L U u n) (obs L U v n)) → s.card ≤ selN j := by
  classical
  have hs := ocaSharp_of_ocat (SetTheory.ocat_of_oca ho)
  have hsym : ∀ j k x y, (x,y) ∈ edge L U j k → (y,x) ∈ edge L U j k :=
    fun _ _ _ _ h ↦ ⟨h.1, fun t ht ↦ ⟨(h.2 t ht).1, (h.2 t ht).2.symm⟩⟩
  have hir : ∀ j k x, (x,x) ∉ edge L U j k := by
    rintro j k ⟨_, u, rfl⟩ h
    obtain ⟨n, hn⟩ := Finset.card_pos.mp ((show 0 < selN j from Nat.zero_lt_succ _).trans_le h.1)
    obtain ⟨t, ht, _⟩ := Finset.mem_image.mp hn
    rcases (h.2 t ht).2 with ha | ha <;> exact ha.2.2.2.2 (hsub u _ ha.2.2.2.1)
  have hd : ∀ j, (⋃ k, edge L U (j+1) k) ⊆ ⋃ k, edge L U j k := by
    intro j p hp
    obtain ⟨k, hk⟩ := mem_iUnion.mp hp
    exact mem_iUnion.mpr ⟨k, (selN_mono (Nat.le_succ j)).trans hk.1,
      fun t ht ↦ ⟨(Nat.le_succ j).trans (hk.2 t ht).1, (hk.2 t ht).2⟩⟩
  rcases hs _ inferInstance inferInstance (edge L U) (open_edge L U) hsym hir hd with
    ⟨C, hc, hh⟩ | ⟨Z, f, ρ, hz, _, he⟩
  · let toF (u : Seq) : range (obs L U) := ⟨_, mem_range_self u⟩
    refine ⟨fun j ↦ toF ⁻¹' C j, fun u ↦ by simpa only [mem_preimage] using
      (mem_iUnion.mp (show toF u ∈ ⋃ j, C j from hc.symm ▸ mem_univ _)),
      fun j u hu v hv s he ↦ le_of_not_gt fun hs ↦ ?_⟩
    choose! a y hy ha using he
    let c : Code := s.image fun n ↦ (n, a n, y n)
    apply hh j (toF u) hu (toF v) hv (Encodable.encode c)
    have heq : decode (Encodable.encode c) = c := by simp [decode]
    refine ⟨?_, ?_⟩
    · rw [heq]
      have hcs : inds c = s := by ext n; simp [inds, c]
      exact hcs.symm ▸ hs.le
    rw [heq]
    intro t ht
    obtain ⟨n, hn, rfl⟩ := Finset.mem_image.mp ht
    exact ⟨hy n hn, ha n hn⟩
  exact (no_tree L M U h1 h2 f ρ hz he).elim

private abbrev Param := ℕ → Lab

/- A Baire space of parameters. After fixing finitely many entries there
is still a uniform bound for the smallest scale we can realise at any
sufficiently late coordinate, independently of its centre. -/

private def rate (p : Param) (n : ℕ) : ℕ :=
  Nat.find (show ∃ k, n ≤ k ∨ n ≤ (p k).2 from ⟨n, .inl le_rfl⟩)

private theorem rate_low (p : Param) (n j : ℕ) (hj : j ≤ n)
    (h : ∀ i < j, (p i).2 < n) : j ≤ rate p n := by
  by_contra! hh
  rcases Nat.find_spec (show ∃ k, n ≤ k ∨ n ≤ (p k).2 from ⟨n, .inl le_rfl⟩) with hn | hn
  · exact not_lt_of_ge (hj.trans hn) hh
  exact not_lt_of_ge hn (h _ hh)

private theorem rate_high (p : Param) (n k : ℕ) (hk : n ≤ (p k).2) :
    rate p n ≤ k :=
  Nat.find_le (.inr hk)

private def seq (p : Param) : Seq :=
  ⟨fun n ↦ ((p n).1,rate p n), tendsto_atTop.2 fun j ↦ by
    filter_upwards [eventually_ge_atTop j,
      eventually_gt_atTop ((Finset.range j).sup fun i ↦ (p i).2)] with n hn h
    exact rate_low _ _ _ hn fun i hi ↦ lt_of_le_of_lt
      (Finset.le_sup (f := fun i ↦ (p i).2) (Finset.mem_range.mpr hi)) h⟩

private theorem thin {ι : Type} [Countable ι] {A : Set Param} (hA : ¬ IsMeagre A)
    (P : ι → Param → Prop) (h : ∀ p ∈ A, ∃ i, P i p) :
    ∃ i, ¬ IsMeagre {p ∈ A | P i p} := by
  by_contra! hg
  apply hA
  exact (isMeagre_iUnion (f := fun i ↦ {p ∈ A | P i p}) hg).mono fun p hp ↦
    let ⟨i, hi⟩ := h p hp
    mem_iUnion_of_mem i (show p ∈ {p ∈ A | P i p} from ⟨hp, hi⟩)

private theorem core {ι : Type} [Countable ι] {A : Set Param} (hA : ¬ IsMeagre A)
    (P : ι → Param → Prop) :
    ∃ B ⊆ A, ¬ IsMeagre B ∧ ∀ p ∈ B, ∀ i, P i p → ¬ IsMeagre {p ∈ A | P i p} := by
  let S i := {p ∈ A | P i p}
  let C := ⋃ i : {i | IsMeagre (S i)}, S i.val
  have hm : IsMeagre C := isMeagre_iUnion fun i ↦ i.property
  refine ⟨A \ C, sdiff_subset, fun h ↦ hA ((h.union hm).mono fun x hx ↦ ?_),
    fun p hp i hi h ↦ hp.2 (mem_iUnion.mpr ⟨⟨i, h⟩, hp.1, hi⟩)⟩
  by_cases hc : x ∈ C
  · exact .inr hc
  exact .inl ⟨hx, hc⟩

private theorem fill {A : Set Param} (hA : ¬ IsMeagre A) (j : ℕ) :
    ∃ k, ∀ᶠ n in atTop, ∀ x, ∃ p ∈ A, (p n).1 = x ∧ j ≤ rate p n ∧ rate p n ≤ k := by
  have h : (interior (closure A)).Nonempty :=
    ne_empty_iff_nonempty.mp fun he ↦ hA (IsNowhereDense.isMeagre he)
  obtain ⟨p, hp⟩ := h
  obtain ⟨s, V, hv, hs⟩ := isOpen_pi_iff.mp isOpen_interior p hp
  let k := max j (s.sup id + 1)
  refine ⟨k, ?_⟩
  filter_upwards [eventually_gt_atTop k,
    eventually_gt_atTop ((Finset.range k).sup fun i ↦ (p i).2)] with n hn hn' x
  let q : Param := fun i ↦ if i < k then p i else (x,n)
  have hq : q ∈ closure A := interior_subset (hs (by
    intro i hi
    have hik : i < k := lt_of_le_of_lt (Finset.le_sup (f := id) hi)
      (lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right _ _))
    simpa only [q, ite_eq_left hik] using (hv i hi).2))
  let t := insert n (Finset.range (k+1))
  have ho : IsOpen (⋂ i ∈ t, {r : Param | r i = q i}) :=
    isOpen_biInter_finset fun i _ ↦ (isOpen_discrete {q i}).preimage
      (show Continuous fun r : Param ↦ r i from continuous_apply i)
  obtain ⟨r, hr, hra⟩ := mem_closure_iff.mp hq _ ho
    (mem_iInter₂.mpr fun _ _ ↦ rfl)
  have he (i) (hi : i ∈ t) : r i = q i := mem_iInter₂.mp hr i hi
  refine ⟨r, hra, ?_, rate_low r _ _ ((le_max_left _ _).trans hn.le) ?_, rate_high _ _ _ ?_⟩
  · rw [he n (Finset.mem_insert_self _ _)]
    simp [q, not_lt.mpr hn.le]
  · intro i hi
    have hik := hi.trans_le (show j ≤ k from le_max_left _ _)
    rw [he i (Finset.mem_insert_of_mem (Finset.mem_range.mpr (by omega))), show q i = _ from
      ite_eq_left hik]
    exact lt_of_le_of_lt
      (Finset.le_sup (f := fun i ↦ (p i).2) (Finset.mem_range.mpr hik)) hn'
  rw [he k (Finset.mem_insert_of_mem (Finset.mem_range.mpr (by omega)))]
  simp [q]

private def conflict (j n : ℕ) (p q : Param) : Prop :=
  ∃ a y, j ≤ a.2 ∧ Hits a y (obs L U (seq p) n) (obs L U (seq q) n)

private theorem clean (j d : ℕ) {A B : Set Param} (hA : ¬ IsMeagre A) (hB : ¬ IsMeagre B)
    (N : ℕ) (h : ∀ p ∈ A, ∀ q ∈ B, ∀ s : Finset ℕ,
      (∀ n ∈ s, N ≤ n ∧ conflict L U j n p q) → s.card ≤ d) :
    ∃ A' ⊆ A, ∃ B' ⊆ B, ¬ IsMeagre A' ∧ ¬ IsMeagre B' ∧
      ∀ᶠ n in atTop, ∀ p ∈ A', ∀ q ∈ B', ¬ conflict L U j n p q := by
  -- Freeze a conflict on a nonmeagre rectangle and decrease the tail bound.
  induction d generalizing A B N with
  | zero =>
    refine ⟨A, Subset.rfl, B, Subset.rfl, hA, hB, ?_⟩
    filter_upwards [eventually_ge_atTop N] with n hn p hp q hq hb
    simpa using h p hp q hq {n} (by simpa using And.intro hn hb)
  | succ d ih =>
    let P (t : ℕ × Lab × ℕ) (p : Param) :=
      (seq p).val t.1 = t.2.1 ∧ t.2.2 ∈ L (seq p) t.1
    let Q (t : ℕ × Lab × ℕ) (q : Param) :=
      ((seq q).val t.1).1 = t.2.1.1 ∧ t.2.1.2 ≤ ((seq q).val t.1).2 ∧ t.2.2 ∉ U (seq q) t.1
    obtain ⟨A', ha, ha', ha''⟩ := core hA P
    obtain ⟨B', hb, hb', hb''⟩ := core hB Q
    by_cases he : ∀ᶠ n in atTop, ∀ p ∈ A', ∀ q ∈ B', ¬ conflict L U j n p q
    · exact ⟨A', ha, B', hb, ha', hb', he⟩
    obtain ⟨n, hn, hbad⟩ := ((not_eventually.mp he).and_eventually
      (eventually_ge_atTop N) |>.mono fun _ h ↦ h.symm).exists
    push Not at hbad
    obtain ⟨p, hp, q, hq, a, y, hj, hl, hr, hk, hy, hny⟩ := hbad
    let t : ℕ × Lab × ℕ := (n,a,y)
    have hap := ha'' p hp t ⟨hl, hy⟩
    have hbq := hb'' q hq t ⟨hr, hk, hny⟩
    have hh : ∀ u ∈ {p ∈ A | P t p}, ∀ v ∈ {q ∈ B | Q t q}, ∀ s : Finset ℕ,
        (∀ i ∈ s, n+1 ≤ i ∧ conflict L U j i u v) → s.card ≤ d := by
      intro u hu v hv s hs
      have hn' : n ∉ s := fun hns ↦ Nat.not_succ_le_self _ (hs _ hns).1
      have hh := h u hu.1 v hv.1 (insert n s) (by
        intro i hi
        rcases Finset.mem_insert.mp hi with rfl | hi
        · exact ⟨hn, a, y, hj, hu.2.1, hv.2.1, hv.2.2.1, hu.2.2, hv.2.2.2⟩
        exact ⟨hn.trans (Nat.le_of_succ_le (hs i hi).1), (hs i hi).2⟩)
      rw [Finset.card_insert_of_notMem hn'] at hh
      omega
    obtain ⟨R, hr, S, hs, he⟩ := ih hap hbq _ hh
    exact ⟨R, hr.trans (fun _ h ↦ h.1), S, hs.trans (fun _ h ↦ h.1), he⟩

private theorem choose_mark (V : Mark) (ho : SetTheory.OCA) (h1 : Extends L M)
    (h2 : Extends M U) (h3 : Extends U V) (hsub : ∀ s n, L s n ⊆ U s n)
    (hne : ∀ s, ∀ᶠ n in atTop, (L s n).Nonempty) :
    ∃ y : ℕ → ℕ → ℕ, ∀ s : Seq, ∀ᶠ n in atTop, y n (s.val n).1 ∈ V s n := by
  classical
  obtain ⟨C, hc, he⟩ := cover L M U ho h1 h2 hsub
  obtain ⟨j, hj⟩ := thin (A := (univ : Set Param)) not_isMeagre_univ_of_baireSpace
    (fun j p ↦ seq p ∈ C j) (fun p _ ↦ hc _)
  obtain ⟨N, hN⟩ := thin hj (fun N p ↦ ∀ n ≥ N, (L (seq p) n).Nonempty)
    fun p _ ↦ eventually_atTop.mp (hne _)
  obtain ⟨A, ha, B, _, ha', hb', hb⟩ := clean L U j _ hN hN 0
    (fun p hp q hq s hs ↦ he j _ hp.1.2 _ hq.1.2 s fun n hn ↦ by
      obtain ⟨a, y, hj, h⟩ := (hs n hn).2
      exact ⟨a, y, hj, .inl h⟩)
  obtain ⟨k, hk⟩ := fill ha' j
  have hw : ∀ᶠ n in atTop, ∀ x, ∃ y, ∀ q ∈ B, (q n).1 = x → k ≤ rate q n →
      y ∈ U (seq q) n := by
    filter_upwards [eventually_ge_atTop N, hk, hb] with n hn ht hd x
    obtain ⟨p, hp, hx, hl, hu⟩ := ht x
    obtain ⟨y, hy⟩ := (ha hp).2 n hn
    exact ⟨y, fun q hq hq' hq'' ↦ of_not_not fun hny ↦
      hd p hp q hq ⟨(seq p).val n, y, hl, rfl, hq'.trans hx.symm, hu.trans hq'', hy, hny⟩⟩
  obtain ⟨d, hd⟩ := eventually_atTop.mp hw
  choose! y hy using hd
  refine ⟨y, fun s ↦ ?_⟩
  have hv (q : Param) (hq : q ∈ B) :
      ∀ᶠ n in atTop, (q n).1 = (s.val n).1 → rate q n ≤ (s.val n).2 →
        y n (s.val n).1 ∈ V s n := by
    filter_upwards [eventually_ge_atTop d, (seq q).property.eventually (eventually_ge_atTop k),
      h3 (seq q) s] with n hn hk he he' hle
    exact he he' hle (hy n hn _ q hq he' hk)
  obtain ⟨m, hm⟩ := thin hb' (fun m q ↦ ∀ n ≥ m, (q n).1 = (s.val n).1 →
    rate q n ≤ (s.val n).2 → y n (s.val n).1 ∈ V s n)
    fun q hq ↦ eventually_atTop.mp (hv q hq)
  obtain ⟨l, hl⟩ := fill hm 0
  filter_upwards [eventually_ge_atTop m, hl, s.property.eventually (eventually_ge_atTop l)]
    with n hn hp hs
  obtain ⟨p, ht, he, _, hle⟩ := hp (s.val n).1
  exact ht.2 n hn he (hle.trans hs)

end Marker

private theorem refl (n x : ℕ) : (x,x) ∈ b.D n :=
  b.mono (Nat.zero_le n) (by rw [b.start]; rfl)

include hf in
private theorem thick (hq : IsHigsonCoronaMap H K q)
    {A B : Set ℕ} (h : ∀ n, ∀ᶠ x in cofinite, x ∈ A → ∀ y, (x, y) ∈ b.D n → y ∈ B)
    (p r : BetaNatRemainder) (hp : A ∈ p.val) (he : q p = q r) : B ∈ r.val := by
  by_contra hn
  have hab : A ∩ B ∈ p.val := inter_mem hp (mem_of_superset (inter_mem hp
    (p.property (h 0))) fun x hx ↦ hx.2 hx.1 x (refl b _ _))
  have hr := Ultrafilter.compl_mem_iff_notMem.mpr hn
  have hs (n) : (near b (A ∩ B) n ∩ near b Bᶜ n).Finite := by
    refine (finite_near b hf (eventually_cofinite.mp (h (n+1))) n).subset ?_
    rintro x ⟨⟨a, ha, hax⟩, c, hc, hcx⟩
    exact ⟨a, fun hh ↦ hc (hh ha.1 c (b.mul n ⟨x, hax, b.flip _ _ _ hcx⟩)), hax⟩
  obtain ⟨f, hslow, h0, h1⟩ := separator b hf
    (RemainderStars.infinite_of_mem (u := p) hab).nonempty
    (RemainderStars.infinite_of_mem (u := r) hr).nonempty
    (disjoint_left.mpr fun _ hx hx' ↦ hx' hx.2) hs
  exact zero_ne_one ((hq.2.2.2.2 p r).mp he f hslow 0 1
    (tendsto_const_nhds.congr' (mem_of_superset hab fun x hx ↦ (h0 x hx).symm))
    (tendsto_const_nhds.congr' (mem_of_superset hr fun x hx ↦ (h1 x hx).symm)))

private theorem clopen_between {A B : Set BetaNatRemainder}
    (ha : IsCompact A) (hb : IsOpen B) (hs : A ⊆ B) :
    ∃ T : Set ℕ, A ⊆ star T ∧ star T ⊆ B := by
  classical
  choose! F hf hg using fun p (hp : p ∈ A) ↦ RemainderStars.exists_star_subset hb (hs hp)
  obtain ⟨t, ht, hc⟩ := ha.elim_nhds_subcover (fun p ↦ star (F p))
    fun p hp ↦ (Stone.isClopen_star _).isOpen.mem_nhds (hf p hp)
  obtain ⟨T, he⟩ := Stone.exists_star_eq_of_isClopen
    (show IsClopen (⋃ p ∈ t, star (F p)) from
      isClopen_biUnion_finset fun _ _ ↦ Stone.isClopen_star _)
  exact ⟨T, he.symm ▸ hc, he.symm ▸ iUnion₂_subset fun p hp ↦ hg p (ht p hp)⟩

private structure Patch (b : Base H) where
  A : Set ℕ
  idx : ℕ → ℕ
  tend : Tendsto idx cofinite cofinite
  stable : ∀ x ∈ A, ∀ y, (x,y) ∈ b.D (idx x+9) → idx y = idx x

/- Ranks of adjacent points differ by at most one at sufficiently large
rank. Two offsets five apart cover the tail by bands of width six, each
strictly inside a block of width ten. -/

private noncomputable def ann (d : ℕ) (hd : d ≤ 5) : Patch b where
  A := {x | let r := rank b hf (singleton_nonempty 0) x
            20 ≤ r ∧ 2 ≤ (r+d) % 10 ∧ (r+d) % 10 ≤ 7}
  idx x := (rank b hf (singleton_nonempty 0) x + d) / 10
  tend := by
    refine Tendsto.cofinite_of_finite_preimage_singleton fun i ↦
      finite_coe_iff.mpr ((finite_near b hf (finite_singleton 0) (10*i+10)).subset ?_)
    intro x hx
    change (rank b hf (singleton_nonempty 0) x + d) / 10 = i at hx
    rw [← rank_le b hf (singleton_nonempty 0)]
    omega
  stable := by
    let r := rank b hf (singleton_nonempty 0)
    have hh (x y k : ℕ) (h : (x,y) ∈ b.D k) : r y ≤ max k (r x) + 1 := by
      obtain ⟨a, ha, hx⟩ := (rank_le b hf (singleton_nonempty 0)).mp
        (le_max_right k (r x))
      exact (rank_le b hf (singleton_nonempty 0)).mpr
        ⟨a, ha, b.mul _ ⟨x, hx, b.mono (le_max_left _ _) h⟩⟩
    intro x hx y hy
    change 20 ≤ r x ∧ 2 ≤ (r x+d) % 10 ∧ (r x+d) % 10 ≤ 7 at hx
    change (x,y) ∈ b.D ((r x + d) / 10 + 9) at hy
    change (r y+d) / 10 = (r x+d) / 10
    have := hh _ _ _ hy
    have := hh _ _ _ (b.flip _ _ _ hy)
    omega

namespace Patch

variable {b} (P : Patch b)

private def band (j : ℕ) := {y | ∃ x ∈ P.A, (x,y) ∈ b.D (P.idx x + j)}

private theorem stable' (j : ℕ) (hj : j ≤ 8) {y : ℕ} (hy : y ∈ P.band j)
    {z : ℕ} (hz : (y, z) ∈ b.D (P.idx y + j)) : z ∈ P.band (j+1) ∧ P.idx z = P.idx y := by
  obtain ⟨x, hx, hxy⟩ := hy
  have he := P.stable x hx y (b.mono (by omega) hxy)
  rw [he] at hz ⊢
  have hxz := b.mul _ (show (x,z) ∈ sq (b.D (P.idx x+j)) from ⟨y,hxy,hz⟩)
  exact ⟨⟨x, hx, hxz⟩, P.stable _ hx _ (b.mono (by omega) hxz)⟩

include P hf in
private theorem index_lift (ho : SetTheory.OCA) (hq : IsHigsonCoronaMap H K q)
    {r : BetaNatRemainder → K} (hf' : IsFinitaryCoarseNat H')
    (hm' : IsMetrizableCoarseNat H') (hr : IsHigsonCoronaMap H' K r) :
    ∃ g : ℕ → ℕ, Tendsto g cofinite cofinite ∧
      ∀ p u : BetaNatRemainder, P.band 7 ∈ p.val → q p = r u → p.val.map P.idx = u.val.map g := by
  classical
  have := hq.2.1
  have hc := hq.2.2.1
  let C := q '' star (P.band 7)
  let O := (q '' (star (P.band 8))ᶜ)ᶜ
  have hC : IsCompact C := (Stone.isClopen_star _).isClosed.isCompact.image hc
  have hO : IsOpen O :=
    ((Stone.isClopen_star _).isOpen.isClosed_compl.isCompact.image hc).isClosed.isOpen_compl
  have hi (n : ℕ) : ∀ᶠ x in cofinite, n ≤ P.idx x := by
    apply P.tend.eventually
    rw [Nat.cofinite_eq_atTop]
    exact eventually_ge_atTop _
  have hsub : C ⊆ O := by
    rintro _ ⟨p, hp, rfl⟩ ⟨u, hu, he⟩
    apply hu
    refine thick b hf hq ?_ p u hp he.symm
    intro n
    filter_upwards [hi n] with x hx ha y hy
    exact (P.stable' 7 (by decide) ha (b.mono (by omega) hy)).1
  choose a ha using hq.2.2.2.1
  let e (z : K) := push (a z) P.idx P.tend
  have he (p) (hp : q p ∈ O) : (e (q p)).val = p.val.map P.idx := by
    have hm : P.band 8 ∈ p.val := of_not_not fun hn ↦ hp ⟨p, hn, rfl⟩
    refine Ultrafilter.coe_le_coe.mp ?_
    intro S hs
    change P.idx ⁻¹' S ∈ p.val at hs
    change P.idx ⁻¹' S ∈ (a (q p)).val
    refine thick b hf hq ?_ p _ (inter_mem hm hs) (ha _).symm
    intro n
    filter_upwards [hi n] with x hx h y hy
    change P.idx y ∈ S
    rw [(P.stable' 8 le_rfl h.1 (b.mono (by omega) hy)).2]
    exact h.2
  have hcont : ContinuousOn e O := by
    intro z hz
    apply ContinuousAt.continuousWithinAt
    rw [continuousAt_def]
    intro V hv
    obtain ⟨W, hw, hw', hz'⟩ := mem_nhds_iff.mp hv
    obtain ⟨S, hs, hs'⟩ := RemainderStars.exists_star_subset hw' hz'
    let U := (q '' (star (P.idx ⁻¹' S))ᶜ)ᶜ
    have hu : IsOpen U :=
      ((Stone.isClopen_star _).isOpen.isClosed_compl.isCompact.image hc).isClosed.isOpen_compl
    have hzu : z ∈ U := by
      rintro ⟨p, hp, rfl⟩
      rw [he p hz, Ultrafilter.mem_map] at hs
      exact hp hs
    exact mem_of_superset (hu.mem_nhds hzu) fun y hy ↦
      hw (hs' (show e y ∈ RemainderStars.star S from
        of_not_not fun hn ↦ hy ⟨a y, hn, ha y⟩))
  have hopen (V : Set K) (hvo : V ⊆ O) (hv : IsOpen V) (hn : V.Nonempty) :
      (interior (e '' V)).Nonempty := by
    obtain ⟨z, hz⟩ := hn
    obtain ⟨A, hA, hsubA⟩ := RemainderStars.exists_star_subset (hv.preimage hc)
      (show a z ∈ q ⁻¹' V from show q (a z) ∈ V by rwa [ha])
    let S := P.idx '' A
    have hs : e z ∈ star S := Ultrafilter.mem_map.mpr
      (mem_of_superset hA (subset_preimage_image _ _))
    choose! v hv' hv'' using fun i (hi : i ∈ S) ↦ hi
    let t (i) := if i ∈ S then v i else i
    have ht : Tendsto t cofinite cofinite := by
      refine Tendsto.cofinite_of_finite_preimage_singleton fun m ↦
        finite_coe_iff.mpr ((finite_singleton m |>.insert (P.idx m)).subset ?_)
      intro i hi
      change t i = m at hi
      rw [← hi]
      by_cases hmem : i ∈ S
      · exact .inl (by simpa [t, hmem] using (hv'' i hmem).symm)
      exact .inr (by simp [t, hmem])
    refine ⟨_, interior_maximal (t := star S) ?_ (Stone.isClopen_star _).isOpen hs⟩
    intro u hu
    let p := push u t ht
    have htA : A ∈ u.val.map t := Ultrafilter.mem_map.mpr
      (mem_of_superset (Stone.mem_star.mp hu) fun i hi ↦
        show t i ∈ A by simpa only [t, ite_eq_left hi] using hv' i hi)
    have hp : q p ∈ V := hsubA (show p ∈ RemainderStars.star A from htA)
    refine ⟨q p, hp, Subtype.ext ?_⟩
    rw [he p (hvo hp)]
    change (u.val.map t).map P.idx = u.val
    rw [Ultrafilter.map_map]
    have ht' : P.idx ∘ t =ᶠ[(u.val : Filter ℕ)] id :=
      mem_of_superset hu fun i hi ↦ by simpa [t, hi] using hv'' i hi
    exact Ultrafilter.coe_injective (by
      change map (P.idx ∘ t) (u.val : Filter ℕ) = _
      rw [map_congr ht', map_id])
  obtain ⟨g, hg, h⟩ := lift_on_compact ho hf' hm' hr hO hC hsub hcont hopen
  refine ⟨g, hg, fun p u hp heq ↦ ?_⟩
  have hp' : q p ∈ C := ⟨p, hp, rfl⟩
  rw [← he p (hsub hp'), heq]
  exact h u (heq ▸ hp')

open Marker

private def valid (s : Seq) (n : ℕ) :=
  (s.val n).1 ∈ P.A ∧ P.idx (s.val n).1 = n

private def radius (s : Seq) (n j : ℕ) := min n (s.val n).2 + j

private def region (s : Seq) (j : ℕ) :=
  {y | ∃ n, P.valid s n ∧ ((s.val n).1, y) ∈ b.D (radius s n j)}

private theorem region_idx {s : Seq} {j n y : ℕ} (hj : j ≤ 7)
    (hn : P.valid s n) (hy : ((s.val n).1, y) ∈ b.D (radius s n j)) :
    P.idx y = n := by
  refine (P.stable _ hn.1 y (b.mono ?_ hy)).trans hn.2
  rw [hn.2]
  unfold radius
  omega

private theorem region_band {s : Seq} {j : ℕ} (hj : j ≤ 7) :
    P.region s j ⊆ P.band 7 := by
  rintro y ⟨n, hn, hy⟩
  refine ⟨_, hn.1, b.mono ?_ hy⟩
  rw [hn.2]
  unfold radius
  omega

variable {r : BetaNatRemainder → K}

include P hf in
private theorem markers (hq : IsHigsonCoronaMap H K q)
    (hr : IsHigsonCoronaMap H' K r) (s : Seq) (j : ℕ) (hj : j ≤ 6) :
    ∃ T : Set ℕ, ∀ p u : BetaNatRemainder, q p = r u →
      (P.region s j ∈ p.val → T ∈ u.val) ∧
      (T ∈ u.val → P.region s (j+1) ∈ p.val) := by
  have := hq.2.1
  let A := q '' star (P.region s j)
  let B := (q '' (star (P.region s (j+1)))ᶜ)ᶜ
  have ha : IsClosed A :=
    ((Stone.isClopen_star _).isClosed.isCompact.image hq.2.2.1).isClosed
  have hb : IsOpen B :=
    ((Stone.isClopen_star _).isOpen.isClosed_compl.isCompact.image hq.2.2.1).isClosed.isOpen_compl
  have hs : A ⊆ B := by
    rintro _ ⟨p, hp, rfl⟩ ⟨v, hv, he⟩
    apply hv
    refine thick b hf hq ?_ p v hp he.symm
    intro m
    have hu : Tendsto P.idx cofinite atTop := Nat.cofinite_eq_atTop ▸ P.tend
    filter_upwards [hu.eventually (eventually_ge_atTop m),
      hu.eventually (s.property.eventually (eventually_ge_atTop m))] with x hx hx' h y hy
    obtain ⟨n, hn, hn'⟩ := h
    rw [P.region_idx (by omega) hn hn'] at hx hx'
    change m ≤ (s.val n).2 at hx'
    exact ⟨n, hn, b.mul (radius s n j) ⟨x, hn', b.mono (by unfold radius; omega) hy⟩⟩
  obtain ⟨T, ht, ht'⟩ := clopen_between (ha.preimage hr.2.2.1).isCompact
    (hb.preimage hr.2.2.1) (preimage_mono hs)
  refine ⟨T, fun p u he ↦ ⟨fun hp ↦ ht (show r u ∈ A from ⟨p, hp, he⟩), ?_⟩⟩
  exact fun hu ↦ of_not_not fun hp ↦ ht' hu ⟨p, hp, he⟩

private theorem witness {I A : Set ℕ} (hi : I.Infinite) {g : ℕ → ℕ}
    (h : ∀ n ∈ I, ∃ x ∈ A, g x = n) :
    ∃ p : BetaNatRemainder, A ∈ p.val ∧ I ∈ p.val.map g := by
  have hh : (A ∩ g ⁻¹' I).Infinite := by
    intro hf
    apply hi
    refine (hf.image g).subset fun n hn ↦ ?_
    obtain ⟨x, hx, he⟩ := h n hn
    exact ⟨x, ⟨hx, show g x ∈ I from he.symm ▸ hn⟩, he⟩
  obtain ⟨p, hp⟩ := Stone.exists_of_infinite hh
  exact ⟨p, inter_mem_iff.mp hp⟩

private structure Labels (P : Patch b) (q r : BetaNatRemainder → K) where
  g : ℕ → ℕ
  finite : Tendsto g cofinite cofinite
  index_eq : ∀ p u : BetaNatRemainder, P.band 7 ∈ p.val → q p = r u →
    p.val.map P.idx = u.val.map g
  T : Seq → ℕ → Set ℕ
  encloses : ∀ s j, j ≤ 6 → ∀ p u : BetaNatRemainder, q p = r u →
    (P.region s j ∈ p.val → T s j ∈ u.val) ∧
    (T s j ∈ u.val → P.region s (j+1) ∈ p.val)

namespace Labels

variable {P} (D : Labels P q r)

open Classical in
private noncomputable def mark (j : ℕ) : Mark := fun s n ↦
  if P.valid s n then D.T s j ∩ D.g ⁻¹' {n} else {0}

private theorem extends_mark (hq : IsHigsonCoronaMap H K q)
    {i j : ℕ} (hi : i < j) (hj : j ≤ 6) : Extends (D.mark i) (D.mark j) := by
  intro s t
  conv => rhs; rw [← Nat.cofinite_eq_atTop]
  rw [eventually_cofinite]
  let I := {n | ¬ ((s.val n).1 = (t.val n).1 → (s.val n).2 ≤ (t.val n).2 →
    D.mark i s n ⊆ D.mark j t n)}
  have bad (n) (hn : n ∈ I) : (s.val n).1 = (t.val n).1 ∧
      (s.val n).2 ≤ (t.val n).2 ∧ ¬ D.mark i s n ⊆ D.mark j t n := by
    simp only [I, mem_ofPred_eq, not_forall] at hn
    exact ⟨hn.choose, hn.choose_spec.choose, hn.choose_spec.choose_spec⟩
  by_contra hinf
  obtain ⟨u, hu, hu'⟩ := witness (I := I) (A := D.T s i \ D.T t j) (g := D.g) hinf (by
    intro n hn
    obtain ⟨he, _, h⟩ := bad n hn
    obtain ⟨x, hx, hx'⟩ := not_subset.mp h
    have hv : P.valid s n ↔ P.valid t n := by simp [valid, he]
    by_cases hs : P.valid s n
    · simp only [mark, ite_eq_left hs, ite_eq_left (hv.mp hs)] at hx hx'
      exact ⟨x, ⟨hx.1, fun h ↦ hx' ⟨h, hx.2⟩⟩, hx.2⟩
    simp only [mark, ite_eq_right hs, ite_eq_right (mt hv.mpr hs)] at hx hx'
    exact (hx' hx).elim)
  obtain ⟨p, hp⟩ := hq.2.2.2.1 (r u)
  have hm := (D.encloses s i (by omega) p u hp).2
    (mem_of_superset hu sdiff_subset)
  rw [← D.index_eq p u (mem_of_superset hm (P.region_band (by omega))) hp] at hu'
  have hm' : P.region t j ∈ p.val := by
    refine mem_of_superset (inter_mem hm (Ultrafilter.mem_map.mp hu')) ?_
    rintro x ⟨⟨n, hn, hy⟩, hx⟩
    change P.idx x ∈ I at hx
    rw [P.region_idx (by omega) hn hy] at hx
    obtain ⟨he, hle, _⟩ := bad n hx
    rw [he] at hy
    exact ⟨n, by simpa only [valid, ← he] using hn, b.mono (by unfold radius; omega) hy⟩
  obtain ⟨x, hx⟩ := Filter.nonempty_of_mem
    (inter_mem hu ((D.encloses t j hj p u hp).1 hm'))
  exact hx.1.2 hx.2

private theorem inhabited (hr : IsHigsonCoronaMap H' K r) (s : Seq) :
    ∀ᶠ n in atTop, (D.mark 0 s n ∩ D.mark 4 s n).Nonempty := by
  rw [← Nat.cofinite_eq_atTop, eventually_cofinite]
  let I := {n | ¬ (D.mark 0 s n ∩ D.mark 4 s n).Nonempty}
  have hv (n) (hn : n ∈ I) : P.valid s n := by
    by_contra h
    exact hn ⟨0, by simp [mark, h]⟩
  by_contra hinf
  obtain ⟨p, hp, hp'⟩ := witness (I := I) (A := P.region s 0) (g := P.idx) hinf
    (fun n hn ↦ ⟨_, ⟨n, hv n hn, refl b _ _⟩, (hv n hn).2⟩)
  obtain ⟨u, hu⟩ := hr.2.2.2.1 (q p)
  rw [D.index_eq p u (mem_of_superset hp (P.region_band (by decide))) hu.symm] at hp'
  have hp4 : P.region s 4 ∈ p.val := by
    refine mem_of_superset hp ?_
    rintro x ⟨n, hn, hx⟩
    exact ⟨n, hn, b.mono (by unfold radius; omega) hx⟩
  obtain ⟨x, hx, hx₀, hx₄⟩ := Filter.nonempty_of_mem (inter_mem (Ultrafilter.mem_map.mp hp')
    (inter_mem ((D.encloses s 0 (by decide) p u hu.symm).1 hp)
      ((D.encloses s 4 (by decide) p u hu.symm).1 hp4)))
  change D.g x ∈ I at hx
  apply hx
  exact ⟨x, by simp [mark, hv _ hx, hx₀, hx₄]⟩

private theorem select (ho : SetTheory.OCA)
    (hq : IsHigsonCoronaMap H K q) (hr : IsHigsonCoronaMap H' K r) :
    ∃ f : ℕ → ℕ, (∀ x ∉ P.A, f x = x) ∧
      ∀ s : Seq, ∀ᶠ n in atTop, P.valid s n →
        f (s.val n).1 ∈ D.T s 6 ∧ D.g (f (s.val n).1) = n := by
  classical
  let L := fun (s : Seq) n ↦ D.mark 0 s n ∩ D.mark 4 s n
  have hl : Extends L (D.mark 2) := by
    intro s t
    filter_upwards [D.extends_mark hq (i := 0) (j := 2) (by decide) (by decide) s t]
      with n h hx hy
    exact inter_subset_left.trans (h hx hy)
  obtain ⟨y, hy⟩ := choose_mark L (D.mark 2) (D.mark 4) (D.mark 6) ho hl
    (D.extends_mark hq (by decide) (by decide)) (D.extends_mark hq (by decide) (by decide))
    (fun _ _ ↦ inter_subset_right) (D.inhabited hr)
  refine ⟨fun x ↦ if x ∈ P.A then y (P.idx x) x else x, fun _ hx ↦ ite_eq_right hx,
    fun s ↦ ?_⟩
  filter_upwards [hy s] with n h hn
  simpa only [mark, ite_eq_left hn.1, hn.2, ite_eq_left hn, mem_inter_iff, mem_preimage,
    mem_singleton_iff] using h

variable {F : ℕ → ℕ} (hF : ∀ s : Seq, ∀ᶠ n in atTop, P.valid s n →
  F (s.val n).1 ∈ D.T s 6 ∧ D.g (F (s.val n).1) = n)

omit [TopologicalSpace K] in
include hF in
private theorem proper (hid : ∀ x ∉ P.A, F x = x) : Tendsto F cofinite cofinite := by
  have he : ∀ᶠ n in atTop, ∀ x ∈ P.A, P.idx x = n → D.g (F x) = n := by
    by_contra h
    have ht : ∃ᶠ n in atTop, ∃ x ∈ P.A, P.idx x = n ∧ D.g (F x) ≠ n := by
      simpa only [not_forall, exists_prop] using not_eventually.mp h
    classical
    let I := {n | ∃ x ∈ P.A, P.idx x = n ∧ D.g (F x) ≠ n}
    choose! v hv hv' hne using fun n (hn : n ∈ I) ↦ hn
    let s : Seq := ⟨fun n ↦ (v n, n), tendsto_id⟩
    obtain ⟨n, hn, hh⟩ := (ht.and_eventually (hF s)).exists
    exact hne n hn (hh ⟨hv n hn, hv' n hn⟩).2
  have hi : Tendsto P.idx cofinite atTop := Nat.cofinite_eq_atTop ▸ P.tend
  refine Tendsto.cofinite_of_finite_preimage_singleton fun y ↦ finite_coe_iff.mpr ?_
  have hx := (hi.eventually he).and ((P.tend.eventually (eventually_cofinite_ne (D.g y))).and
    (eventually_cofinite_ne y))
  refine (eventually_cofinite.mp hx).subset fun x hy hh ↦ ?_
  change F x = y at hy
  by_cases ha : x ∈ P.A
  · exact hh.2.1 (by rw [← hy]; exact (hh.1 _ ha rfl).symm)
  exact hh.2.2 ((hid x ha).symm.trans hy)

include hf in
private theorem expand (hq : IsHigsonCoronaMap H K q) {A : Set ℕ}
    {O : Set K} (ho : IsOpen O) (ha : star A ⊆ q ⁻¹' O) :
    ∃ (T : Set ℕ) (m : ℕ → ℕ), star T ⊆ q ⁻¹' O ∧ Tendsto m atTop atTop ∧
      ∀ᶠ n in atTop, ∀ x ∈ A, P.idx x = n → ∀ y, (x, y) ∈ b.D (m n + 7) → y ∈ T := by
  classical
  have := hq.2.1
  have hc := hq.2.2.1
  obtain ⟨T, ht, ht'⟩ := clopen_between
    ((((Stone.isClopen_star A).isClosed.isCompact.image hc).isClosed.preimage hc).isCompact)
    (ho.preimage hc) (preimage_mono (image_subset_iff.mpr ha))
  let good (n k) := ∀ x ∈ A, P.idx x = n → ∀ y, (x, y) ∈ b.D (k + 7) → y ∈ T
  have hg (k) : ∀ᶠ n in atTop, good n k := by
    have hsub : star (near b A (k+7)) ⊆ star T := by
      obtain ⟨r, hr, he⟩ := move_near b hf hq A (k+7)
      intro p hp
      have hh := he p hp
      exact ht ⟨push p r hr, hh.1, (hh.2 _ rfl).symm⟩
    have hfin := Stone.star_subset_iff.mp hsub
    have he := ((finite_near b hf hfin (k+7)).image P.idx).eventually_cofinite_notMem
    rw [Nat.cofinite_eq_atTop] at he
    filter_upwards [he] with n hn x hx hxn y hy
    exact of_not_not fun h ↦ hn ⟨x, ⟨y, ⟨⟨x, hx, hy⟩, h⟩, b.flip _ _ _ hy⟩, hxn⟩
  let m n := Nat.findGreatest (good n) n
  refine ⟨T, m, ht', tendsto_atTop.mpr fun k ↦ ?_, ?_⟩
  · filter_upwards [hg k, eventually_ge_atTop k] with n hn hnk
    exact Nat.le_findGreatest hnk hn
  filter_upwards [hg 0] with n hn
  exact Nat.findGreatest_spec (Nat.zero_le n) hn

include hf hF in
private theorem preserves (hq : IsHigsonCoronaMap H K q) (hr : IsHigsonCoronaMap H' K r)
    (p u : BetaNatRemainder) (hp : P.A ∈ p.val) (hu : u.val = p.val.map F) :
    q p = r u := by
  classical
  have := hq.2.1
  by_contra hn
  obtain ⟨O, W, ho, hw, hpo, huw, hd⟩ := t2_separation hn
  obtain ⟨A, ha, ha'⟩ := RemainderStars.exists_star_subset (ho.preimage hq.2.2.1) hpo
  obtain ⟨Z, hz, hz'⟩ := RemainderStars.exists_star_subset (hw.preimage hr.2.2.1) huw
  obtain ⟨T, m, ht, hm, he⟩ := expand (P := P) hf hq ho ha'
  have hZ : F ⁻¹' Z ∈ p.val := Ultrafilter.mem_map.mp (hu ▸ hz)
  let I := P.idx '' (P.A ∩ A ∩ F ⁻¹' Z)
  have hi : I ∈ p.val.map P.idx := Ultrafilter.mem_map.mpr
    (mem_of_superset (inter_mem (inter_mem hp ha) hZ) (subset_preimage_image _ _))
  choose! x hx hx' using fun n (hn : n ∈ I) ↦ hn
  let s : Seq := ⟨fun n ↦ (x n,m n), hm⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp (he.and (hF s))
  let J := I ∩ Ici N
  have hi' : J.Infinite := by
    apply RemainderStars.infinite_of_mem (u := push p P.idx P.tend)
    refine inter_mem hi ((push p P.idx P.tend).property ?_)
    rw [Nat.cofinite_eq_atTop]
    exact Ici_mem_atTop _
  have hv (n) (hn : n ∈ I) : P.valid s n := ⟨(hx n hn).1.1, hx' n hn⟩
  obtain ⟨v, hv', hv''⟩ := witness (A := D.T s 6 ∩ Z) (g := D.g) hi' (by
    intro n hn
    have hh := (hN n hn.2).2 (hv n hn.1)
    exact ⟨F (x n), ⟨hh.1, (hx n hn.1).2⟩, hh.2⟩)
  obtain ⟨w, hw'⟩ := hq.2.2.2.1 (r v)
  have hrw := (D.encloses s 6 le_rfl w v hw').2 (mem_of_superset hv' inter_subset_left)
  rw [← D.index_eq w v (mem_of_superset hrw (P.region_band le_rfl)) hw'] at hv''
  have hwt : T ∈ w.val := by
    refine mem_of_superset (inter_mem hrw (Ultrafilter.mem_map.mp hv'')) ?_
    rintro y ⟨⟨n, hn, hy⟩, hy'⟩
    change P.idx y ∈ J at hy'
    rw [P.region_idx le_rfl hn hy] at hy'
    exact (hN n hy'.2).1 (x n) (hx n hy'.1).1.2 hn.2 y
      (b.mono (by unfold radius; change min n (m n) + 7 ≤ m n + 7; omega) hy)
  have hwv : r v ∈ W := hz' (show Z ∈ v.val from mem_of_superset hv' inter_subset_right)
  exact disjoint_left.mp hd (show q w ∈ O from ht hwt) (hw'.symm ▸ hwv)

end Labels

include hf in
private theorem lift (ho : SetTheory.OCA) (hq : IsHigsonCoronaMap H K q)
    (hf' : IsFinitaryCoarseNat H') (hm' : IsMetrizableCoarseNat H')
    (hr : IsHigsonCoronaMap H' K r) :
    ∃ f : ℕ → ℕ, Tendsto f cofinite cofinite ∧
      ∀ p u : BetaNatRemainder, P.A ∈ p.val → u.val = p.val.map f → q p = r u := by
  classical
  obtain ⟨g, hg, hg'⟩ := P.index_lift hf ho hq hf' hm' hr
  choose! T ht using P.markers hf hq hr
  let D : P.Labels q r := ⟨g, hg, hg', T, ht⟩
  obtain ⟨f, hid, hf''⟩ := D.select ho hq hr
  exact ⟨f, D.proper hf'' hid, D.preserves hf hf'' hq hr⟩

end Patch

private theorem finiteLift_of_oca (ho : SetTheory.OCA) : FiniteLift := by
  classical
  intro H H' K K' _ _ q q' h hf hm hf' hm' hq hq'
  let r := h.symm ∘ q'
  have hr : IsHigsonCoronaMap H' K r :=
    ⟨hq.1, hq.2.1, h.symm.continuous.comp hq'.2.2.1, h.symm.surjective.comp hq'.2.2.2.1,
      fun p u ↦ h.symm.injective.eq_iff.trans (hq'.2.2.2.2 p u)⟩
  obtain ⟨b⟩ := base hf hm
  let P := ann b hf 0 (by decide)
  let Q := ann b hf 5 le_rfl
  have hcover (p : BetaNatRemainder) : P.A ∪ Q.A ∈ p.val := by
    refine p.property (mem_of_superset
      (finite_near b hf (finite_singleton 0) 20).compl_mem_cofinite ?_)
    intro x hx
    have ha : 20 < rank b hf (singleton_nonempty 0) x :=
      lt_of_not_ge fun hn ↦ hx ((rank_le b hf _).mp hn)
    simp only [P, Q, ann, mem_union, mem_ofPred_eq]
    omega
  obtain ⟨f, ht, hl⟩ := P.lift hf ho hq hf' hm' hr
  obtain ⟨g, ht', hl'⟩ := Q.lift hf ho hq hf' hm' hr
  refine ⟨P.A.piecewise f g, Tendsto.piecewise (ht.mono_left inf_le_left)
    (ht'.mono_left inf_le_left), fun p u he ↦ ?_⟩
  apply h.symm.injective
  rw [h.symm_apply_apply]
  by_cases hp : P.A ∈ p.val
  · refine hl p u hp (he.trans (Ultrafilter.coe_injective (Filter.map_congr ?_)))
    exact mem_of_superset hp fun x hx ↦ piecewise_eq_of_mem _ _ _ hx
  have hp' := Ultrafilter.compl_mem_iff_notMem.mpr hp
  have hq'' : Q.A ∈ p.val := mem_of_superset (inter_mem (hcover p) hp')
    fun _ hx ↦ hx.1.resolve_left hx.2
  refine hl' p u hq'' (he.trans (Ultrafilter.coe_injective (Filter.map_congr ?_)))
  exact mem_of_superset hp' fun x hx ↦ piecewise_eq_of_notMem _ _ _ hx

/-- Under OCA, every homeomorphism between the two Higson coronas
is induced by a coarse equivalence. -/
public theorem proved0566 (ho : SetTheory.OCA) :
    BanakhProtasovHigsonCoronaHomeoInducedByCoarseEquiv :=
  iff_finiteLift.mpr (finiteLift_of_oca ho)

/-- Under OCA, the homeomorphism type of the Higson corona determines
a metrizable finitary coarse structure up to coarse equivalence. -/
public theorem proved0567 (ho : SetTheory.OCA) :
    BanakhProtasovHomeoHigsonCoronasCoarseEquivConsistent :=
  rigidity_of_finiteLift (finiteLift_of_oca ho)

/-- Banakh and Protasov, Problem 3.7(2), under PFA. -/
public theorem induced_of_pfa (hp : SetTheory.PFA) :
    BanakhProtasovHigsonCoronaHomeoInducedByCoarseEquiv :=
  proved0566 (SetTheory.oca_of_pfa hp)

/-- Banakh and Protasov, Problem 3.7(1), under PFA. -/
public theorem rigidity_of_pfa (hp : SetTheory.PFA) :
    BanakhProtasovHomeoHigsonCoronasCoarseEquivConsistent :=
  proved0567 (SetTheory.oca_of_pfa hp)

end TopologyByExample.OpenProblems.Resolved.TbeOp0566
