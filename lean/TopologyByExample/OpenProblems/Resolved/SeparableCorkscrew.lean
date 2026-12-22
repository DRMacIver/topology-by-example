/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CorkscrewSequences
public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Theorems.CountablyCompactJones

/-!
# A separable, first countable, regular, pseudocompact space that is not Baire

Every function `F` from the naturals to `ℝ ^ ℤ` is assigned a set of an almost disjoint family.
Split it, or an infinite subset along which `F` converges if there is one, into two infinite sets
`A F` and `B F`. In the Ψ-space `Y` of all these sets, a continuous map `Y → ℝ ^ ℤ` with restriction
`F` to the naturals takes the same value at the points `A F` and `B F`.

* Glue copies of `Y` indexed by `ℤ` alternately along the points `A F` and along the points `B F`,
  and add two ends. This gives a separable, first countable `T₃` space, and a continuous real
  function takes the same value at both ends.
* Let `a` and `b` be the ends. Take the sequences that are eventually `a`, with the topology of
  the sequences in a corkscrew, but such that neighbourhoods restrict almost all coordinates to the
  same set. This space is regular and strongly connected, and not a Baire space.
* It is first countable, since only finitely many coordinates and one neighbourhood of `a` are
  involved, and separable, since it is a countable union of images of `Z ^ ℕ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SeparableCorkscrew

/-! ### The almost disjoint family -/

/-- The functions on the naturals that are diagonalized. -/
abbrev Fn : Type := ℕ → ℤ → ℝ

theorem exists_injective_code : ∃ c : Fn → ℕ → Bool, Function.Injective c := by
  have h : Cardinal.mk Fn = Cardinal.mk (ℕ → Bool) := by
    simp [Fn, Cardinal.mk_real, Cardinal.continuum_power_aleph0]
  obtain ⟨e⟩ := Cardinal.eq.mp h
  exact ⟨e, e.injective⟩

/-- The set assigned to a function. -/
def base (F : Fn) : Set ℕ := (Ellentuck.branch (exists_injective_code.choose F)).val

theorem infinite_base (F : Fn) : (base F).Infinite := (Ellentuck.branch _).property

theorem finite_inter_base {F G : Fn} (h : F ≠ G) : (base F ∩ base G).Finite :=
  almostDisjoint_binaryBranchFamily.finite_inter (mem_range_self _) (mem_range_self _)
    (injective_binaryBranch.ne (exists_injective_code.choose_spec.ne h))

/-- The function converges along a set of naturals. -/
def Lim (F : Fn) (S : Set ℕ) (l : ℤ → ℝ) : Prop := Tendsto F (cofinite ⊓ 𝓟 S) (𝓝 l)

theorem exists_split {S : Set ℕ} (hS : S.Infinite) : ∃ T : Bool → Set ℕ, (∀ e, T e ⊆ S) ∧
    (∀ e, (T e).Infinite) ∧ Disjoint (T false) (T true) := by
  let g := hS.natEmbedding
  let k (e : Bool) (n : ℕ) : ℕ := (g (2 * n + e.toNat)).val
  have hk {e e' : Bool} {m n : ℕ} (h : k e m = k e' n) : e = e' ∧ m = n := by
    have := g.injective (Subtype.ext h)
    cases e <;> cases e' <;> simp at this ⊢ <;> omega
  refine ⟨fun e ↦ range (k e), fun e ↦ ?_, fun e ↦ infinite_range_of_injective fun _ _ h ↦
    (hk h).2, disjoint_left.mpr ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (g _).property
  · rintro _ ⟨m, rfl⟩ ⟨n, h⟩
    exact Bool.noConfusion (hk h).1

theorem exists_halves (F : Fn) : ∃ T : Bool → Set ℕ, (∀ e, T e ⊆ base F) ∧
    (∀ e, (T e).Infinite) ∧ Disjoint (T false) (T true) ∧
      ((∃ l, ∀ e, Lim F (T e) l) ∨ ∀ e l, ¬ Lim F (T e) l) := by
  by_cases h : ∃ S ⊆ base F, S.Infinite ∧ ∃ l, Lim F S l
  · obtain ⟨S, hSF, hS, l, hl⟩ := h
    obtain ⟨T, hTS, hT, hd⟩ := exists_split hS
    exact ⟨T, fun e ↦ (hTS e).trans hSF, hT, hd, Or.inl ⟨l, fun e ↦
      hl.mono_left (inf_le_inf_left _ (principal_mono.mpr (hTS e)))⟩⟩
  · obtain ⟨T, hTS, hT, hd⟩ := exists_split (infinite_base F)
    exact ⟨T, hTS, hT, hd, Or.inr fun e l hl ↦ h ⟨T e, hTS e, hT e, l, hl⟩⟩

/-- The two sets assigned to a function. -/
def half (F : Fn) : Bool → Set ℕ := (exists_halves F).choose

theorem infinite_half (F : Fn) (e : Bool) : (half F e).Infinite :=
  (exists_halves F).choose_spec.2.1 e

theorem finite_inter_half {F G : Fn} {e e' : Bool} (h : (F, e) ≠ (G, e')) :
    (half F e ∩ half G e').Finite := by
  by_cases hF : F = G
  · subst hF
    have hd := (exists_halves F).choose_spec.2.2.1
    cases e <;> cases e'
    · exact (h rfl).elim
    · rw [show half F false ∩ half F true = ∅ from hd.inter_eq]; exact finite_empty
    · rw [show half F true ∩ half F false = ∅ from hd.symm.inter_eq]; exact finite_empty
    · exact (h rfl).elim
  · exact (finite_inter_base hF).subset
      (inter_subset_inter ((exists_halves F).choose_spec.1 e) ((exists_halves G).choose_spec.1 e'))

theorem half_injective {F G : Fn} {e e' : Bool} (h : half F e = half G e') : (F, e) = (G, e') := by
  by_contra hne
  have := finite_inter_half hne
  rw [← h, inter_self] at this
  exact infinite_half F e this

/-- The almost disjoint family of all these sets. -/
def family : Set (Set ℕ) := range fun p : Fn × Bool ↦ half p.1 p.2

theorem pairwise_family : family.Pairwise fun A B ↦ (A ∩ B).Finite := by
  rintro _ ⟨p, rfl⟩ _ ⟨q, rfl⟩ h
  exact finite_inter_half fun hpq ↦
    h (congrArg (fun p : Fn × Bool ↦ half p.1 p.2) hpq)

/-- The Ψ-space of the family. -/
abbrev Y : Type := PsiSpace family

instance : T2Space Y := PsiSpace.t2Space pairwise_family

instance : ZeroDimensionalSpace Y := PsiSpace.zeroDimensionalSpace pairwise_family

instance : SeparableSpace Y := PsiSpace.separableSpace (by
  rintro _ ⟨p, rfl⟩
  exact infinite_half _ _)

instance : T3Space Y := inferInstance

/-- The point of the Ψ-space given by one of the two sets of a function. -/
def pt (F : Fn) (e : Bool) : Y := .point ⟨half F e, mem_range_self (F, e)⟩

theorem lim_of_continuous {f : Y → ℤ → ℝ} (hf : Continuous f) (F : Fn) (e : Bool) :
    Lim (f ∘ .nat) (half F e) (f (pt F e)) := by
  refine tendsto_def.mpr fun U hU ↦ mem_inf_principal.mpr ?_
  obtain ⟨V, hVU, hV, hxV⟩ := mem_nhds_iff.mp hU
  have h := PsiSpace.isOpen_iff.mp (hV.preimage hf) ⟨half F e, mem_range_self (F, e)⟩ hxV
  refine mem_cofinite.mpr (h.subset fun n hn ↦ ?_)
  simp only [mem_compl_iff, mem_ofPred_eq, not_forall] at hn
  exact ⟨hn.1, fun h ↦ hn.2 (hVU h)⟩

/-- Every continuous map identifies the two points of some function. -/
theorem exists_apply_eq {f : Y → ℤ → ℝ} (hf : Continuous f) :
    ∃ F, f (pt F false) = f (pt F true) := by
  let F : Fn := f ∘ .nat
  refine ⟨F, ?_⟩
  rcases (exists_halves F).choose_spec.2.2.2 with ⟨l, hl⟩ | h
  · have he (e : Bool) : f (pt F e) = l := by
      have := (infinite_half F e).cofinite_inf_principal_neBot
      exact tendsto_nhds_unique (lim_of_continuous hf F e) (hl e)
    rw [he, he]
  · exact (h false _ (lim_of_continuous hf F false)).elim

/-! ### The corkscrew -/

open DoubleJones

theorem isClosed_range_pt (e : Bool) : IsClosed (range fun F ↦ pt F e) := by
  have h : (range fun F ↦ pt F e) = PsiSpace.point '' range fun F ↦
      (⟨half F e, mem_range_self (F, e)⟩ : family) := by
    rw [← range_comp]
    rfl
  rw [h]
  exact PsiSpace.isClosed_image_point _

/-- The two closed sets along which the levels are glued. -/
def gluing : Data Y where
  H := range fun F ↦ pt F false
  K := range fun F ↦ pt F true
  closedH := isClosed_range_pt false
  closedK := isClosed_range_pt true
  disjoint := by
    refine disjoint_left.mpr ?_
    rintro _ ⟨F, rfl⟩ ⟨G, h⟩
    have h := congrArg Subtype.val (PsiSpace.point.inj h)
    exact Bool.noConfusion (Prod.mk.inj (half_injective h)).2

/-- The levels with two ends. -/
abbrev Z : Type := Space gluing

instance : SeparableSpace Z := gluing.separableSpace

instance : T3Space Z := inferInstance

theorem apply_neg_eq_apply_pos {f : Z → ℝ} (hf : Continuous f) : f .neg = f .pos := by
  obtain ⟨F, hF⟩ := exists_apply_eq (f := fun y n ↦ f (gluing.chart n y))
    (continuous_pi fun n ↦ hf.comp (gluing.continuous_chart n))
  have hF (n : ℤ) := congrFun hF n
  have hs (n : ℤ) : f (gluing.chart n (pt F false)) = f (gluing.chart (n + 1) (pt F false)) := by
    by_cases hn : n % 2 = 0
    · exact congrArg f (gluing.chart_add_one_of_even hn (mem_range_self F))
    · rw [hF, hF]
      exact congrArg f (gluing.chart_add_one_of_odd hn (mem_range_self F))
  have hc (n : ℤ) : f (gluing.chart n (pt F false)) = f (gluing.chart 0 (pt F false)) := by
    induction n with
    | zero => rfl
    | succ n ih => rw [← hs, ih]
    | pred n ih => rw [← ih, hs (-n - 1), sub_add_cancel]
  have hneg := (hf.tendsto _).comp (gluing.tendsto_neg fun _ ↦ pt F false)
  have hpos := (hf.tendsto _).comp (gluing.tendsto_pos fun _ ↦ pt F false)
  exact (tendsto_nhds_unique (hneg.congr hc) tendsto_const_nhds).trans
    (tendsto_nhds_unique (hpos.congr hc) tendsto_const_nhds).symm

instance : (𝓝[≠] (Space.pos : Z)).NeBot :=
  (tendsto_nhdsWithin_iff.mpr ⟨gluing.tendsto_pos fun _ ↦ pt 0 false,
    Eventually.of_forall fun n h ↦ by simp [Data.chart] at h⟩).neBot

/-! ### Sequences with uniform neighbourhoods -/

open CorkscrewSequences

section

variable {Z : Type*} [TopologicalSpace Z] {a b : Z}

theorem firstCountableTopology [T1Space Z] [FirstCountableTopology Z] (hab : a ≠ b) :
    FirstCountableTopology (Seqs True a b) := by
  choose L hL hLa using fun z : Z ↦ (nhds_basis_opens z).exists_antitone_subbasis
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := x.property
  have hO (m : ℕ) : box (start x) (fun i ↦ L (x.val i) m) ∈ 𝓝 x := by
    let P (i : ℕ) : Set Z := L (x.val i) m ∩ {z | start x < i → z ≠ b}
    have hP : IsOpen (box (start x) P : Set (Seqs True a b)) := by
      refine isOpen_box hab (fun i ↦ (hL _ m).2.inter ?_) (fun _ ↦ ⟨L a m ∩ {b}ᶜ, ?_⟩)
        fun i hi h ↦ h.2 hi rfl
      · by_cases h : start x < i
        · simpa [h] using isOpen_ne
        · simp [h]
      · filter_upwards [eventually_ge_atTop n, eventually_gt_atTop (start x)] with i hi hi'
        simp only [P, hn i hi, hi', forall_const]
        rfl
    exact mem_of_superset (hP.mem_nhds fun i _ ↦ ⟨(hL _ m).1, ne_of_start_lt hab x⟩)
      fun y hy i hi ↦ (hy i hi).1
  refine HasBasis.isCountablyGenerated (ι := ℕ) (p := fun _ ↦ True)
    (s := fun m ↦ box (start x) fun i ↦ L (x.val i) m) ⟨fun W ↦
      ⟨fun hW ↦ ?_, fun ⟨m, _, hm⟩ ↦ mem_of_superset (hO m) hm⟩⟩
  obtain ⟨V, hVW, hV, hxV⟩ := mem_nhds_iff.mp hW
  obtain ⟨O, hOo, hOu, hxO, hOV⟩ := isOpen_iff.mp hV x hxV
  obtain ⟨U, hU⟩ := hOu trivial
  obtain ⟨k, hk⟩ := eventually_atTop.mp hU
  let N := max (max n k) (start x)
  have h (i : ℕ) (hi : start x ≤ i) : ∀ᶠ m in atTop, L (x.val i) m ⊆ O i :=
    (hLa (x.val i)).eventually_subset ((hOo i).mem_nhds (hxO i hi))
  have h' : ∀ᶠ m in atTop, ∀ i ∈ Iic N, start x ≤ i → L (x.val i) m ⊆ O i :=
    (eventually_all_finite (finite_Iic N)).mpr fun i _ ↦ by
      by_cases hi : start x ≤ i
      · exact (h i hi).mono fun _ hm _ ↦ hm
      · exact Eventually.of_forall fun _ h ↦ (hi h).elim
  obtain ⟨m, hm⟩ := h'.exists
  refine ⟨m, trivial, fun y hy ↦ hVW (hOV fun i hi ↦ ?_)⟩
  by_cases hiN : i ≤ N
  · exact hm i hiN hi (hy i hi)
  · have h₁ : x.val i = x.val N := (hn i (by omega)).trans (hn N (by omega)).symm
    have h₂ : O i = O N := (hk i (by omega)).trans (hk N (by omega)).symm
    have hy := hy i hi
    beta_reduce at hy
    rw [h₁] at hy
    rw [h₂]
    exact hm N self_mem_Iic (by omega) hy

theorem separableSpace [SeparableSpace Z] : SeparableSpace (Seqs True a b) := by
  have : Nonempty Z := ⟨a⟩
  let D : ℕ × ℕ → Seqs True a b := fun p ↦ cut p.1 (denseSeq (ℕ → Z) p.2)
  refine SeparableSpace.of_denseRange D (dense_iff_inter_open.mpr fun W hW ⟨x, hx⟩ ↦ ?_)
  obtain ⟨k, hk⟩ := x.property
  obtain ⟨_, hv, n, rfl⟩ := (denseRange_denseSeq (ℕ → Z)).inter_open_nonempty _
    (hW.preimage (continuous_cut k)) ⟨x.val, by rwa [mem_preimage, cut_eq x hk]⟩
  exact ⟨_, hv, (k, n), rfl⟩

end

/-- The sequences in the corkscrew that are eventually its upper end. -/
abbrev Example : Type := Seqs True (Space.pos : Z) Space.neg

theorem pos_ne_neg : (Space.pos : Z) ≠ Space.neg := by simp

/-- A regular, first countable, separable, pseudocompact space need not be a Baire space. -/
theorem exists_regular_firstCountable_separable_pseudocompact_not_baire :
    ∃ (X : Type) (_ : TopologicalSpace X), RegularSpace X ∧ FirstCountableTopology X ∧
      FrechetUrysohnSpace X ∧ SeparableSpace X ∧ (∀ S : Set (Set X),
        (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
      StronglyConnectedSpace X ∧ PseudocompactSpace X ∧ ¬ BaireSpace X := by
  have h₁ : FirstCountableTopology Example := firstCountableTopology pos_ne_neg
  have h₂ : SeparableSpace Example := separableSpace
  have h₃ : StronglyConnectedSpace Example :=
    stronglyConnectedSpace pos_ne_neg fun _ hf ↦ (apply_neg_eq_apply_pos hf).symm
  exact ⟨Example, inferInstance, regularSpace pos_ne_neg, h₁, inferInstance, h₂,
    fun S hS hd ↦ hd.countable_of_isOpen (fun s hs ↦ (hS s hs).1) fun s hs ↦ (hS s hs).2,
    h₃, inferInstance, not_baireSpace pos_ne_neg⟩

end TopologyByExample.OpenProblems.Solutions.SeparableCorkscrew
