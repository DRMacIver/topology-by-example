/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.OpenProblems.Resolved.Coordinates
public import TopologyByExample.OpenProblems.Resolved.Expansion
import TopologyByExample.OpenProblems.Resolved.ConvergentSequences
import TopologyByExample.OpenProblems.Resolved.LocallyCountable
import TopologyByExample.OpenProblems.Resolved.Stationary

/-!
# Compacta with hereditarily collectionwise Hausdorff squares under Martin's axiom

Under Martin's axiom for `ℵ₁` dense sets, a compact Hausdorff space `X` is metrizable if every
subspace of `X × X` is collectionwise Hausdorff.

If `X` is not second countable, it contains a sequence `y` of points indexed by the countable
ordinals, each of them isolated in the closure of the sequence. We may assume that this closure is
all of `X`. The closures `K β` of the initial segments are second countable, and countably many
coordinate functions separate the points of `K β`. By the pressing-down lemma and the discreteness
of locally countable families, for almost all `β` the coordinates with index below `β` already
separate the points of `K β`. So for almost all `β` there is exactly one point `l β` of `K β` with
the same coordinates below `β` as `y β`. The points `(y β, l β)` and `(l β, y β)` form a discrete
subspace of the square, and another use of the pressing-down lemma shows that it has no disjoint
open expansion.

The question is B32 in the list of contributed problems in *Problems from Topology Proceedings*,
where it is attributed to P. Nyikos.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.SquareMA

open SetTheory Coordinates Expansion CountableStationary

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X] {y : OmegaOne → X}

/-- The ordinals for which the smaller coordinates do not separate the points of `K β` do not form
a stationary set. -/
theorem not_isStationary_bad (hMA : MartinsAxiomKappa ℵ₁) (hX : Expands (X × X))
    [CountablyTightSpace X] (hd : DenseRange y) (s : System y) :
    ¬IsStationary {β | ∃ u ∈ K y β, ∃ v ∈ K y β, u ≠ v ∧ s.Sim β u v} := by
  intro hS
  set S := {β | ∃ u ∈ K y β, ∃ v ∈ K y β, u ≠ v ∧ s.Sim β u v}
  have : Nonempty X := ⟨y ⊥⟩
  have hS' : ∀ β ∈ S, ∃ u, u ∈ K y β ∧ ∃ v, v ∈ K y β ∧ u ≠ v ∧ s.Sim β u v := fun β hβ ↦ hβ
  choose! u hu v hv hne hsim using hS'
  have hex (β) : ∃ p : OmegaOne × ℕ, β ∈ S → s.e p.1 p.2 (u β) ≠ s.e p.1 p.2 (v β) := by
    by_cases hβ : β ∈ S
    · obtain ⟨γ, n, h⟩ := s.exists_ne hd (hne β hβ)
      exact ⟨(γ, n), fun _ ↦ h⟩
    · exact ⟨(⊥, 0), fun h ↦ (hβ h).elim⟩
  choose p hp using hex
  let w (β : OmegaOne) : X × X := (u β, v β)
  let W (β : OmegaOne) : Set (X × X) := {q | s.e (p β).1 (p β).2 q.1 ≠ s.e (p β).1 (p β).2 q.2}
  have hW (β) : IsOpen (W β) := isOpen_ne_fun
    ((s.continuous _ _).comp continuous_fst) ((s.continuous _ _).comp continuous_snd)
  have : CountablyTightSpace (X × X) := countablyTightSpace_prod
  obtain ⟨V, c, hV, hVc⟩ := LocallyCountable.exists_discrete_partition (S := S) (w := w) (W := W)
    hMA (fun n ↦ countablyTightSpace_pow n) (fun β _ ↦ hW β) (fun β hβ ↦ hp β hβ) (fun β _ ↦ by
      refine (OmegaOne.countable_Iic (p β).1).mono ?_
      rintro γ ⟨hγ, hγW⟩
      by_contra hn
      exact hγW (hsim γ hγ _ (not_le.1 hn) _))
  obtain ⟨k, hk⟩ := exists_fiber hS c (to_countable _)
  set T := {β ∈ S | c β = k}
  have hE : IsDiscrete (w '' T) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.2 ?_
    rintro _ ⟨β, hβ, rfl⟩
    refine ⟨V β, (hV β hβ.1).1, ?_⟩
    ext z
    constructor
    · rintro ⟨hz, γ, hγ, rfl⟩
      by_cases h : β = γ
      · rw [h]
        rfl
      · exact (hVc β hβ.1 γ hγ.1 h (hβ.2.trans hγ.2.symm) hz).elim
    · rintro rfl
      exact ⟨(hV β hβ.1).2, β, hβ, rfl⟩
  have hinj {β γ} (hβ : β ∈ T) (hγ : γ ∈ T) (h : w β = w γ) : β = γ := by
    by_contra hne
    refine hVc β hβ.1 γ hγ.1 hne (hβ.2.trans hγ.2.symm) ?_
    rw [← h]
    exact (hV β hβ.1).2
  obtain ⟨G, hG, hdis⟩ := hX _ hE
  have hpair (β) : ∃ q : OmegaOne × OmegaOne, β ∈ T →
      q.1 < β ∧ q.2 < β ∧ (y q.1, y q.2) ∈ G (w β) := by
    by_cases hβ : β ∈ T
    · obtain ⟨hGo, hGw⟩ := hG _ ⟨β, hβ, rfl⟩
      obtain ⟨P, Q, hP, hQ, huP, hvQ, hPQ⟩ := isOpen_prod_iff.1 hGo _ _ hGw
      obtain ⟨_, hP', γ, hγ, rfl⟩ := mem_closure_iff.1 (hu β hβ.1) P hP huP
      obtain ⟨_, hQ', δ, hδ, rfl⟩ := mem_closure_iff.1 (hv β hβ.1) Q hQ hvQ
      exact ⟨(γ, δ), fun _ ↦ ⟨hγ, hδ, hPQ ⟨hP', hQ'⟩⟩⟩
    · exact ⟨(⊥, ⊥), fun h ↦ (hβ h).elim⟩
  choose q hq using hpair
  obtain ⟨a, ha⟩ := exists_constant hk q (fun β ↦ max (q β).1 (q β).2)
    (fun β hβ ↦ max_lt (hq β hβ).1 (hq β hβ).2.1) (fun μ ↦ by
      refine ((OmegaOne.countable_Iic μ).prod (OmegaOne.countable_Iic μ)).mono ?_
      rintro _ ⟨β, ⟨-, hβ⟩, rfl⟩
      exact ⟨(le_max_left (q β).1 (q β).2).trans_eq hβ,
        (le_max_right (q β).1 (q β).2).trans_eq hβ⟩)
  have hac := not_countable_of_isStationary ha
  obtain ⟨β, hβ, -⟩ := exists_gt_mem hac ⊥
  obtain ⟨γ, hγ, hβγ⟩ := exists_gt_mem hac β
  have h₁ := (hq β hβ.1).2.2
  have h₂ := (hq γ hγ.1).2.2
  rw [hβ.2] at h₁
  rw [hγ.2] at h₂
  exact disjoint_left.1 (hdis _ ⟨β, hβ.1, rfl⟩ _ ⟨γ, hγ.1, rfl⟩ fun h ↦
    hβγ.ne (hinj hβ.1 hγ.1 h)) h₁ h₂

/-- A closed box: the points whose coordinates with index in the finite set `D` are close to
prescribed rational numbers. -/
def Box (s : System y) (D : Finset (OmegaOne × ℕ × ℚ)) (k : ℕ) : Set X :=
  {x | ∀ p ∈ D, |s.e p.1 p.2.1 x - p.2.2| ≤ 1 / ((k : ℝ) + 1)}

omit [CompactSpace X] [T2Space X] in
theorem isClosed_box (s : System y) (D : Finset (OmegaOne × ℕ × ℚ)) (k : ℕ) :
    IsClosed (Box s D k) := by
  have : Box s D k = ⋂ p ∈ D, {x | |s.e p.1 p.2.1 x - p.2.2| ≤ 1 / ((k : ℝ) + 1)} := by
    ext x
    simp [Box]
  rw [this]
  exact isClosed_biInter fun p _ ↦
    isClosed_le ((s.continuous _ _).sub continuous_const).abs continuous_const

omit [T2Space X] in
/-- If the coordinates below `β` separate the points of `K β`, the boxes given by them form a base
at the points of `K β`. -/
theorem exists_rational_box (s : System y) {β : OmegaOne}
    (hβ : ∀ u ∈ K y β, ∀ v ∈ K y β, s.Sim β u v → u = v) {l : X} (hl : l ∈ K y β) {V : Set X}
    (hV : IsOpen V) (hlV : l ∈ V) :
    ∃ (D : Finset (OmegaOne × ℕ × ℚ)) (k : ℕ), (∀ p ∈ D, p.1 < β) ∧ l ∈ Box s D k ∧
      ∀ x ∈ K y β, x ∈ Box s D k → x ∈ V := by
  classical
  obtain ⟨H, hH, ε, hε, h⟩ := s.exists_box (isClosed_K (y := y) β).isCompact hV (l := l)
    (J := {p | p.1 < β}) (fun x hx hxV ↦ by
      by_contra! hn
      exact hxV (hβ x hx l hl (fun γ hγ n ↦ hn (γ, n) hγ) ▸ hlV))
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt (half_pos hε)
  have hpos : (0 : ℝ) < 1 / ((k : ℝ) + 1) := by positivity
  have hr (p : OmegaOne × ℕ) : ∃ r : ℚ, |s.e p.1 p.2 l - r| < 1 / ((k : ℝ) + 1) :=
    exists_rat_near _ hpos
  choose r hr using hr
  refine ⟨H.image fun p ↦ (p.1, p.2, r p), k, ?_, ?_, fun x hx hxB ↦ h x hx fun p hp ↦ ?_⟩
  · intro p hp
    obtain ⟨p', hp', rfl⟩ := Finset.mem_image.1 hp
    exact hH hp'
  · intro p hp
    obtain ⟨p', hp', rfl⟩ := Finset.mem_image.1 hp
    exact (hr p').le
  · have h₁ := abs_le.1 (hxB (p.1, p.2, r p) (Finset.mem_image.2 ⟨p, hp, rfl⟩))
    have h₂ := abs_lt.1 (hr p)
    simp only at h₁
    exact abs_le.2 ⟨by linarith, by linarith⟩

/-- There is no dense `ω₁`-sequence of isolated points if the closures of countable sets are second
countable. -/
theorem no_sequence (hMA : MartinsAxiomKappa ℵ₁) (hX : Expands (X × X))
    (hK : ∀ β, SecondCountableTopology (K y β)) (hd : DenseRange y) (hy : ∀ α, IsOpen {y α})
    (hinj : Function.Injective y) : False := by
  classical
  have : CountablyTightSpace X := ConvergentSequences.countablyTightSpace hX
  obtain ⟨s⟩ := exists_system hy hK
  obtain ⟨h, hh⟩ := s.exists_sim
  -- the ordinals for which there is a unique point of `K β` similar to `y β`
  obtain ⟨S, hS, hSlim, hSuniq⟩ : ∃ S : Set OmegaOne, IsStationary S ∧
      (∀ β ∈ S, ∃ l ∈ K y β, s.Sim β l (y β)) ∧
      ∀ β ∈ S, ∀ u ∈ K y β, ∀ v ∈ K y β, s.Sim β u v → u = v := by
    have hC := (isClub_closed h).isStationary cof_ne
    set B := {β | ∃ u ∈ K y β, ∃ v ∈ K y β, u ≠ v ∧ s.Sim β u v}
    have hB : ¬IsStationary B := not_isStationary_bad hMA hX hd s
    set C := {β | ⊥ < β ∧ ∀ δ < β, Order.succ δ < β ∧ h δ < β}
    have hun : IsStationary ((C \ B) ∪ B) := hC.mono fun β hβ ↦ by
      by_cases hb : β ∈ B
      · exact Or.inr hb
      · exact Or.inl ⟨hβ, hb⟩
    refine ⟨C \ B, ((isStationary_union_iff cof_ne).1 hun).resolve_right hB,
      fun β hβ ↦ hh β hβ.1.1 hβ.1.2 β, fun β hβ u hu v hv huv ↦ ?_⟩
    by_contra hne
    exact hβ.2 ⟨u, hu, v, hv, hne, huv⟩
  have : Nonempty X := ⟨y ⊥⟩
  choose! l hl hls using hSlim
  have hly (β) (hβ : β ∈ S) (γ) : l β ≠ y γ := by
    intro h
    have hγ : γ < β := by
      obtain ⟨_, hz, δ, hδ, rfl⟩ := mem_closure_iff.1 (hl β hβ) _ (hy γ) h
      exact hinj hz ▸ hδ
    obtain ⟨n, hn⟩ := s.isolates γ
    have : s.e γ n (y β) = s.e γ n (y γ) := by
      rw [← hls β hβ γ hγ n, h]
    exact hγ.ne' (hinj (hn _ this))
  let E : Set (X × X) := (fun β ↦ (y β, l β)) '' S ∪ (fun β ↦ (l β, y β)) '' S
  have hE : IsDiscrete E := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.2 ?_
    rintro _ (⟨β, hβ, rfl⟩ | ⟨β, hβ, rfl⟩)
    · refine ⟨{y β} ×ˢ Set.univ, (hy β).prod isOpen_univ, ?_⟩
      ext z
      constructor
      · rintro ⟨hz, ⟨γ, hγ, rfl⟩ | ⟨γ, hγ, rfl⟩⟩
        · rw [hinj (show y γ = y β from hz.1)]
          rfl
        · exact (hly γ hγ β hz.1).elim
      · rintro rfl
        exact ⟨⟨rfl, mem_univ _⟩, Or.inl ⟨β, hβ, rfl⟩⟩
    · refine ⟨Set.univ ×ˢ {y β}, isOpen_univ.prod (hy β), ?_⟩
      ext z
      constructor
      · rintro ⟨hz, ⟨γ, hγ, rfl⟩ | ⟨γ, hγ, rfl⟩⟩
        · exact (hly γ hγ β hz.2).elim
        · rw [hinj (show y γ = y β from hz.2)]
          rfl
      · rintro rfl
        exact ⟨⟨mem_univ _, rfl⟩, Or.inr ⟨β, hβ, rfl⟩⟩
  obtain ⟨G, hG, hdis⟩ := hX E hE
  let V (β : OmegaOne) : Set X :=
    {x | (y β, x) ∈ G (y β, l β)} ∩ {x | (x, y β) ∈ G (l β, y β)}
  have hV (β) (hβ : β ∈ S) : IsOpen (V β) ∧ l β ∈ V β := by
    have h₁ := hG (y β, l β) (Or.inl ⟨β, hβ, rfl⟩)
    have h₂ := hG (l β, y β) (Or.inr ⟨β, hβ, rfl⟩)
    exact ⟨(h₁.1.preimage (by fun_prop : Continuous fun x ↦ (y β, x))).inter
      (h₂.1.preimage (by fun_prop : Continuous fun x ↦ (x, y β))), h₁.2, h₂.2⟩
  have hconf (β) (hβ : β ∈ S) (γ) (hγ : γ ∈ S) (h₁ : y β ∈ V γ) (h₂ : y γ ∈ V β) : False := by
    refine disjoint_left.1 (hdis (y β, l β) (Or.inl ⟨β, hβ, rfl⟩) (l γ, y γ)
      (Or.inr ⟨γ, hγ, rfl⟩) fun h ↦ ?_) h₂.1 h₁.2
    exact hly γ hγ β (congrArg Prod.fst h).symm
  -- boxes given by smaller coordinates, constant on a stationary set
  have hbox (β) : ∃ b : Finset (OmegaOne × ℕ × ℚ) × ℕ, β ∈ S → (∀ p ∈ b.1, p.1 < β) ∧
      l β ∈ Box s b.1 b.2 ∧ ∀ x ∈ K y β, x ∈ Box s b.1 b.2 → x ∈ V β := by
    by_cases hβ : β ∈ S
    · obtain ⟨D, k, h⟩ := exists_rational_box s (hSuniq β hβ) (hl β hβ) (hV β hβ).1 (hV β hβ).2
      exact ⟨(D, k), fun _ ↦ h⟩
    · exact ⟨(∅, 0), fun h ↦ (hβ h).elim⟩
  choose b hb using hbox
  have hbot {β} (hβ : β ∈ S) : ⊥ < β := by
    obtain ⟨_, -, δ, hδ, -⟩ := mem_closure_iff.1 (hl β hβ) _ isOpen_univ (mem_univ _)
    exact bot_le.trans_lt hδ
  obtain ⟨⟨D, k⟩, hT⟩ := exists_constant hS b (fun β ↦ (b β).1.sup fun p ↦ p.1)
    (fun β hβ ↦ (Finset.sup_lt_iff (hbot hβ)).2 (hb β hβ).1) (fun μ ↦ by
      have hc : (Iic μ ×ˢ (Set.univ : Set (ℕ × ℚ))).Countable :=
        (OmegaOne.countable_Iic μ).prod (to_countable _)
      refine ((countable_ofPred_finite_subset hc).preimage_of_injOn
        (f := fun D : Finset (OmegaOne × ℕ × ℚ) ↦ (D : Set (OmegaOne × ℕ × ℚ)))
        Finset.coe_injective.injOn |>.prod (to_countable (Set.univ : Set ℕ))).mono ?_
      rintro _ ⟨β, ⟨-, hβ⟩, rfl⟩
      refine ⟨⟨Finset.finite_toSet _, fun p hp ↦ ⟨?_, mem_univ _⟩⟩, mem_univ _⟩
      exact hβ ▸ Finset.le_sup (f := fun p : OmegaOne × ℕ × ℚ ↦ p.1) hp)
  set T := {β ∈ S | b β = (D, k)}
  have hTb (β) (hβ : β ∈ T) : (∀ p ∈ D, p.1 < β) ∧ l β ∈ Box s D k ∧
      ∀ x ∈ K y β, x ∈ Box s D k → x ∈ V β := by
    have := hb β hβ.1
    rwa [hβ.2] at this
  have hTc := not_countable_of_isStationary hT
  obtain ⟨z, hz⟩ := LocallyCountable.exists_accumulation hTc l
  have hzB : z ∈ Box s D k := by
    by_contra hn
    refine hz _ (isClosed_box s D k).isOpen_compl hn (countable_empty.mono ?_)
    rintro β ⟨hβ, hβB⟩
    exact hβB (hTb β hβ).2.1
  obtain ⟨δ, hδ⟩ := exists_mem_K hd z
  obtain ⟨β, hβ, hδβ⟩ := exists_gt_mem hTc δ
  have hzV : z ∈ V β := (hTb β hβ).2.2 z (K_mono hδβ.le hδ) hzB
  obtain ⟨H, -, ε, hε, hH⟩ := s.exists_box isCompact_univ (hV β hβ.1).1 (l := z)
    (J := Set.univ) (fun x _ hxV ↦ by
      obtain ⟨γ, n, h⟩ := s.exists_ne hd (fun h ↦ hxV (h ▸ hzV) : x ≠ z)
      exact ⟨(γ, n), mem_univ _, h⟩)
  have hO : IsOpen {x | ∀ p ∈ H, |s.e p.1 p.2 x - s.e p.1 p.2 z| < ε} := by
    have : {x | ∀ p ∈ H, |s.e p.1 p.2 x - s.e p.1 p.2 z| < ε} =
        ⋂ p ∈ H, {x | |s.e p.1 p.2 x - s.e p.1 p.2 z| < ε} := by
      ext x
      simp
    rw [this]
    exact isOpen_biInter_finset fun p _ ↦
      isOpen_lt ((s.continuous _ _).sub continuous_const).abs continuous_const
  have hunc := hz _ hO (fun p _ ↦ by simpa using hε)
  obtain ⟨η, ⟨hη, hηO⟩, hη'⟩ := exists_gt_mem hunc (max β (H.sup fun p ↦ p.1))
  obtain ⟨hβη, hHη⟩ := max_lt_iff.1 hη'
  refine hconf β hβ.1 η hη.1 ((hTb η hη).2.2 _ (mem_K hβη) fun p hp ↦ ?_)
    (hH _ (mem_univ _) fun p hp ↦ ?_)
  · rw [← hls β hβ.1 p.1 ((hTb β hβ).1 p hp) p.2.1]
    exact (hTb β hβ).2.1 p hp
  · have hpη : p.1 < η := (Finset.le_sup (f := fun p : OmegaOne × ℕ ↦ p.1) hp).trans_lt hHη
    rw [← hls η hη.1 p.1 hpη p.2]
    exact (hηO p hp).le

/-- Under Martin's axiom, a compact Hausdorff space whose square has disjoint expansions of
discrete subspaces is second countable. -/
theorem secondCountable (hMA : MartinsAxiomKappa ℵ₁) (hX : Expands (X × X)) :
    SecondCountableTopology X := by
  by_contra hn
  obtain ⟨y, O, hO, hd⟩ := ConvergentSequences.exists_disjoint_sequence hMA hX hn
  let L : Set X := closure (range y)
  have : CompactSpace L := isCompact_iff_compactSpace.1 isClosed_closure.isCompact
  have hL : Expands (L × L) :=
    hX.of_isEmbedding (IsEmbedding.subtypeVal.prodMap IsEmbedding.subtypeVal)
  let t (α : OmegaOne) : L := ⟨y α, subset_closure ⟨α, rfl⟩⟩
  have hO' (α β) (h : y β ∈ O α) : β = α := by
    by_contra hne
    exact disjoint_left.1 (hd β α hne) (hO β).2 h
  have hinj : Function.Injective t := fun α β h ↦
    hO' β α ((show y α = y β from congrArg Subtype.val h) ▸ (hO β).2)
  have hdense : DenseRange t := by
    intro x
    rw [closure_subtype]
    have : Subtype.val '' range t = range y := by
      rw [← range_comp]
      rfl
    rw [this]
    exact x.property
  refine no_sequence (y := t) hMA hL (fun β ↦ ?_) hdense (fun α ↦ ?_) hinj
  · exact ConvergentSequences.secondCountable_closure hMA hL
      ((OmegaOne.countable_Iio β).image t)
  · have : {t α} = Subtype.val ⁻¹' O α := by
      refine Subset.antisymm (singleton_subset_iff.2 (hO α).2) fun x hx ↦ ?_
      by_contra hne
      obtain ⟨_, ⟨hzO, hzα⟩, β, rfl⟩ := mem_closure_iff.1 x.property (O α \ {y α})
        ((hO α).1.sdiff isClosed_singleton) ⟨hx, fun h ↦ hne (Subtype.ext h)⟩
      exact hzα (congrArg y (hO' α β hzO))
    rw [this]
    exact (hO α).1.preimage continuous_subtypeVal

omit [CompactSpace X] [T2Space X] in
/-- The statement of TBE-OP-0590 under Martin's axiom for `ℵ₁` dense sets. -/
theorem op0590_of_martinsAxiom (hMA : MartinsAxiomKappa ℵ₁) :
    PearlTopologyProceedings1.PearlB32CompactHereditarilyCwhSquareMetrizable := by
  intro X _ hc ht hs
  have := secondCountable hMA (expands_of_forall hs)
  exact metrizableSpace_of_t3_secondCountable X

end TopologyByExample.OpenProblems.Resolved.SquareMA
