/-
Copyright (c) 2026 Conrad Conrad. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Conrad Conrad
-/
module

public import TopologyByExample.OpenProblems.Resolved.KuratowskiComposants.Tower
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular


/-!
# The inverse limit

`Thread f` is the inverse limit of the tower, as a subset of `ℕ → ℝ`.  We show it is a
compact connected space, that the set `Pset f` of points marked infinitely often is a dense
`G_δ`, and that a proper subcontinuum contains at most one point of `Pset f`.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Conrad Conrad.
-/

@[expose] public section


open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.KuratowskiComposants

variable {f : ℕ → ℝ → ℝ} {j m n : ℕ}

/-- The inverse limit of the tower. -/
def Thread (f : ℕ → ℝ → ℝ) : Set (ℕ → ℝ) :=
  {ξ | ∀ n, ξ n ∈ I01 ∧ f (n + 1) (ξ (n + 1)) = ξ n}

lemma Tower.cont' (hT : Tower f) (i : ℕ) (h1 : 1 ≤ i) : Continuous (f i) := by
  obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' h1
  exact hT.cont i

lemma pr_cont (hT : Tower f) (j n : ℕ) : Continuous (pr f j n) :=
  pr_continuous (fun i h1 _ => hT.cont' i h1) j

lemma thread_pr {ξ : ℕ → ℝ} (hξ : ξ ∈ Thread f) (h : j ≤ n) : pr f j n (ξ n) = ξ j := by
  induction n, h using Nat.le_induction with
  | base => rw [pr_self]; rfl
  | succ n hn ih => rw [pr_succ_apply hn, (hξ n).2, ih]

lemma pr_step_left (h : m + 1 ≤ n) (s : ℝ) : pr f m n s = f (m + 1) (pr f (m + 1) n s) := by
  induction n, h using Nat.le_induction generalizing s with
  | base => rw [pr_succ_apply le_rfl, pr_self, pr_self]; rfl
  | succ n hn ih => rw [pr_succ_apply (by omega), pr_succ_apply hn, ih]

/-- Threads through a coherent family of sets `D m`. -/
lemma exists_thread (D : ℕ → Set ℝ) (hD : ∀ m, D m ⊆ I01)
    (hmaps : ∀ m, MapsTo (f (m + 1)) (D (m + 1)) (D m))
    (hsurj : ∀ m, SurjOn (f (m + 1)) (D (m + 1)) (D m)) (n : ℕ) {t : ℝ} (ht : t ∈ D n) :
    ∃ ξ ∈ Thread f, (∀ m, ξ m ∈ D m) ∧ ξ n = t := by
  have hσ : ∀ m y, ∃ s, y ∈ D m → s ∈ D (m + 1) ∧ f (m + 1) s = y := by
    intro m y
    by_cases hy : y ∈ D m
    · obtain ⟨s, hs, hsy⟩ := hsurj m hy
      exact ⟨s, fun _ => ⟨hs, hsy⟩⟩
    · exact ⟨0, fun h => absurd h hy⟩
  choose σ hσ using hσ
  let u : ℕ → ℝ := fun d => Nat.rec t (fun d s => σ (n + d) s) d
  have husucc : ∀ d, u (d + 1) = σ (n + d) (u d) := fun d => rfl
  have huD : ∀ d, u d ∈ D (n + d) := by
    intro d
    induction d with
    | zero => exact ht
    | succ d ih => rw [husucc]; exact (hσ (n + d) (u d) ih).1
  have huf : ∀ d, f (n + d + 1) (u (d + 1)) = u d := fun d => by
    rw [husucc]; exact (hσ (n + d) (u d) (huD d)).2
  have hprD : ∀ m n', m ≤ n' → ∀ s ∈ D n', pr f m n' s ∈ D m := by
    intro m n' h
    induction n', h using Nat.le_induction with
    | base => intro s hs; rw [pr_self]; exact hs
    | succ k hk ih => intro s hs; rw [pr_succ_apply hk]; exact ih _ (hmaps k hs)
  let ξ : ℕ → ℝ := fun m => if m ≤ n then pr f m n t else u (m - n)
  have hξle : ∀ m, m ≤ n → ξ m = pr f m n t := fun m hm => by simp only [ξ, hm, ite_true]
  have hξu : ∀ d, ξ (n + d) = u d := by
    intro d
    rcases Nat.eq_zero_or_pos d with rfl | hd
    · rw [Nat.add_zero, hξle n le_rfl, pr_self]; rfl
    · have h1 : ¬ (n + d ≤ n) := by omega
      have h2 : n + d - n = d := by omega
      simp only [ξ, h1, ite_false, h2]
  have hξD : ∀ m, ξ m ∈ D m := by
    intro m
    by_cases hm : m ≤ n
    · rw [hξle m hm]; exact hprD m n hm t ht
    · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le (not_le.mp hm).le
      rw [hξu]; exact huD d
  refine ⟨ξ, fun m => ⟨hD m (hξD m), ?_⟩, hξD, ?_⟩
  · by_cases hm : m + 1 ≤ n
    · rw [hξle _ hm, hξle m (by omega)]
      exact (pr_step_left hm t).symm
    · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le (show n ≤ m by omega)
      rw [show n + d + 1 = n + (d + 1) from rfl, hξu, hξu]
      exact huf d
  · have := hξu 0
    rwa [Nat.add_zero] at this

lemma thread_closed (hT : Tower f) : IsClosed (Thread f) := by
  have : Thread f = ⋂ n, ({ξ : ℕ → ℝ | ξ n ∈ I01} ∩ {ξ | f (n + 1) (ξ (n + 1)) = ξ n}) := by
    ext ξ
    simp only [Thread, mem_iInter, mem_inter_iff]
    rfl
  rw [this]
  exact isClosed_iInter fun n => (isClosed_Icc.preimage (continuous_apply n)).inter
    (isClosed_eq ((hT.cont n).comp (continuous_apply (n + 1))) (continuous_apply n))

lemma thread_compact (hT : Tower f) : CompactSpace (Thread f) :=
  isCompact_iff_compactSpace.mp (IsCompact.of_isClosed_subset
    (isCompact_univ_pi fun _ => isCompact_Icc) (thread_closed hT) (fun _ hξ n _ => (hξ n).1))

lemma continuous_coord (n : ℕ) : Continuous (fun ξ : Thread f => ξ.val n) :=
  (continuous_apply n).comp continuous_subtypeVal

lemma exists_point (hT : Tower f) (n : ℕ) {t : ℝ} (ht : t ∈ I01) :
    ∃ ξ : Thread f, ξ.val n = t := by
  obtain ⟨ξ, hξ, -, hξn⟩ := exists_thread (f := f) (fun _ => I01) (fun _ => subset_rfl)
    (fun m s _ => hT.mem m s) (fun m => (hT.surj m).mono Lmid_subset subset_rfl) n ht
  exact ⟨⟨ξ, hξ⟩, hξn⟩

/-- Cylinders over a single coordinate form a neighbourhood base. -/
lemma exists_cylinder (hT : Tower f) {O : Set (Thread f)} (hO : IsOpen O) {ξ : Thread f}
    (hξ : ξ ∈ O) (k0 : ℕ) :
    ∃ k, k0 ≤ k ∧ ∃ ε > 0, ∀ η : Thread f, |η.val k - ξ.val k| < ε → η ∈ O := by
  obtain ⟨O', hO', rfl⟩ := isOpen_induced_iff.mp hO
  obtain ⟨S, u, hu, hsub⟩ := isOpen_pi_iff.mp hO' ξ.val hξ
  set k := max k0 (S.sup id) with hk
  have hSk : ∀ i ∈ S, i ≤ k := fun i hi =>
    (Finset.le_sup (f := id) hi).trans (le_max_right _ _)
  have hW : IsOpen (⋂ i ∈ S, pr f i k ⁻¹' u i) :=
    isOpen_biInter_finset fun i hi => (hu i hi).1.preimage (pr_cont hT i k)
  have hmem : ξ.val k ∈ ⋂ i ∈ S, pr f i k ⁻¹' u i := by
    simp only [mem_iInter, mem_preimage]
    intro i hi
    rw [thread_pr ξ.property (hSk i hi)]
    exact (hu i hi).2
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hW _ hmem
  refine ⟨k, le_max_left _ _, ε, hε, fun η hη => hsub ?_⟩
  intro i hi
  have h1 := hball (show η.val k ∈ Metric.ball (ξ.val k) ε by
    rw [Metric.mem_ball, Real.dist_eq]; exact hη)
  simp only [mem_iInter, mem_preimage] at h1
  have h2 := h1 i (Finset.mem_coe.mp hi)
  rwa [thread_pr η.property (hSk i (Finset.mem_coe.mp hi))] at h2

/-- The marked set of a level. -/
def Mk : Set ℝ := {s | s < 1 / 4 ∨ 3 / 4 < s}

lemma isOpen_Mk : IsOpen Mk := by
  have : Mk = Iio (1 / 4) ∪ Ioi (3 / 4) := by ext s; rfl
  rw [this]
  exact isOpen_Iio.union isOpen_Ioi

/-- The points marked at infinitely many levels. -/
def Pset (f : ℕ → ℝ → ℝ) : Set (Thread f) := {ξ | ∀ m, ∃ i, m ≤ i ∧ ξ.val (i + 1) ∈ Mk}

lemma Pset_eq (f : ℕ → ℝ → ℝ) :
    Pset f = ⋂ m, ⋃ i, ⋃ (_ : m ≤ i), {ξ : Thread f | ξ.val (i + 1) ∈ Mk} := by
  ext ξ
  simp only [Pset, mem_iInter, mem_iUnion, exists_prop]
  rfl

lemma Pset_aux_open (m : ℕ) :
    IsOpen (⋃ i, ⋃ (_ : m ≤ i), {ξ : Thread f | ξ.val (i + 1) ∈ Mk}) :=
  isOpen_iUnion fun i => isOpen_iUnion fun _ => isOpen_Mk.preimage (continuous_coord (i + 1))

lemma Pset_aux_dense (hT : Tower f) (m : ℕ) :
    Dense (⋃ i, ⋃ (_ : m ≤ i), {ξ : Thread f | ξ.val (i + 1) ∈ Mk}) := by
  rw [dense_iff_inter_open]
  rintro U hU ⟨ξ, hξ⟩
  obtain ⟨k, -, ε, hε, hcyl⟩ := exists_cylinder hT hU hξ 0
  obtain ⟨n, hmn, hkn, hlt⟩ := hT.dense k m (ξ.val k) ε (ξ.property k).1 hε
  obtain ⟨η, hη⟩ := exists_point hT (n + 1) (show (0 : ℝ) ∈ I01 from ⟨le_rfl, zero_le_one⟩)
  refine ⟨η, hcyl η ?_, mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨hmn, ?_⟩⟩⟩
  · have h1 := (η.property n).2
    rw [hη] at h1
    rw [← thread_pr η.property hkn, ← h1]
    exact hlt
  · change η.val (n + 1) ∈ Mk
    rw [hη]
    left
    norm_num

lemma Pset_isGδ (f : ℕ → ℝ → ℝ) : IsGδ (Pset f) := by
  rw [Pset_eq]
  exact IsGδ.iInter_of_isOpen Pset_aux_open

lemma Pset_dense (hT : Tower f) : Dense (Pset f) := by
  have := thread_compact hT
  rw [Pset_eq]
  exact dense_iInter_of_isOpen_nat Pset_aux_open (Pset_aux_dense hT)

/-- **Key property.** A closed connected set containing two points of `Pset f` is everything. -/
theorem eq_univ_of_two (hT : Tower f) {C : Set (Thread f)} (hC : IsClosed C)
    (hpc : IsPreconnected C) {ξ η : Thread f} (hξC : ξ ∈ C) (hηC : η ∈ C)
    (hξP : ξ ∈ Pset f) (hηP : η ∈ Pset f) (hne : ξ ≠ η) : C = univ := by
  obtain ⟨k, hk⟩ : ∃ k, ξ.val k ≠ η.val k := by
    by_contra h
    exact hne (Subtype.ext (funext fun k => by_contra fun hk => h ⟨k, hk⟩))
  have hdiff : ∀ j, k ≤ j → ξ.val j ≠ η.val j := fun j hj h =>
    hk (by rw [← thread_pr ξ.property hj, ← thread_pr η.property hj, h])
  have hproj : ∀ j, k ≤ j → ∀ y ∈ I01, ∃ ζ ∈ C, ζ.val j = y := by
    intro j hj y hy
    obtain ⟨i1, hi1, hm1⟩ := hξP j
    obtain ⟨i2, hi2, hm2⟩ := hηP j
    set n := max (i1 + 1) (i2 + 1) with hn
    have h1n : i1 + 1 ≤ n := le_max_left _ _
    have h2n : i2 + 1 ≤ n := le_max_right _ _
    have hjn : j ≤ n := by omega
    have hout : ∀ (θ : Thread f) (i : ℕ), j ≤ i → i + 1 ≤ n → θ.val (i + 1) ∈ Mk →
        θ.val n ∉ Fset f j n := by
      intro θ i hji hin hM hF
      have h := hF.2 (i + 1) (by omega) hin
      rw [thread_pr θ.property hin] at h
      rcases hM with h' | h'
      · linarith [h.1]
      · linarith [h.2]
    have hsurj := hT.sep n j hjn (ξ.val n) (η.val n) (ξ.property n).1 (η.property n).1
      (hout ξ i1 hi1 h1n hm1) (hout η i2 hi2 h2n hm2)
      (by rw [thread_pr ξ.property hjn, thread_pr η.property hjn]; exact hdiff j hj)
    obtain ⟨s, hs, hsy⟩ := hsurj hy
    have himg : IsPreconnected ((fun ζ : Thread f => ζ.val n) '' C) :=
      hpc.image _ (continuous_coord n).continuousOn
    have hsC : s ∈ (fun ζ : Thread f => ζ.val n) '' C :=
      himg.ordConnected.uIcc_subset ⟨ξ, hξC, rfl⟩ ⟨η, hηC, rfl⟩ hs
    obtain ⟨ζ, hζ, hζs⟩ := hsC
    have hζs' : ζ.val n = s := hζs
    exact ⟨ζ, hζ, by rw [← thread_pr ζ.property hjn, hζs', hsy]⟩
  rw [eq_univ_iff_forall]
  by_contra h
  obtain ⟨θ, hθ⟩ := not_forall.mp h
  obtain ⟨k', hk', ε, hε, hcyl⟩ :=
    exists_cylinder hT hC.isOpen_compl (show θ ∈ Cᶜ from hθ) k
  obtain ⟨ζ, hζC, hζ⟩ := hproj k' hk' (θ.val k') (θ.property k').1
  exact hcyl ζ (by rw [hζ, sub_self, abs_zero]; exact hε) hζC

/-- The sub-limit determined by a family of sets. -/
def Lim (f : ℕ → ℝ → ℝ) (D : ℕ → Set ℝ) : Set (Thread f) := {ζ | ∀ m, ζ.val m ∈ D m}

lemma lim_isClosed {D : ℕ → Set ℝ} (hD : ∀ m, IsClosed (D m)) : IsClosed (Lim f D) := by
  have : Lim f D = ⋂ m, (fun ζ : Thread f => ζ.val m) ⁻¹' D m := by
    ext ζ
    simp only [Lim, mem_iInter, mem_preimage]
    rfl
  rw [this]
  exact isClosed_iInter fun m => (hD m).preimage (continuous_coord m)

/-- An inverse limit of closed connected sets with surjective bonding maps is connected. -/
theorem lim_isPreconnected (hT : Tower f) (D : ℕ → Set ℝ) (hDI : ∀ m, D m ⊆ I01)
    (hDcl : ∀ m, IsClosed (D m)) (hDpc : ∀ m, IsPreconnected (D m))
    (hmaps : ∀ m, MapsTo (f (m + 1)) (D (m + 1)) (D m))
    (hsurj : ∀ m, SurjOn (f (m + 1)) (D (m + 1)) (D m)) : IsPreconnected (Lim f D) := by
  have := thread_compact hT
  rw [isPreconnected_closed_iff]
  rintro t t' ht ht' hcov ⟨a, haY, hat⟩ ⟨b, hbY, hbt'⟩
  set Y := Lim f D with hY
  have hYcl : IsClosed Y := lim_isClosed hDcl
  have hpair : ∀ n, ∃ p : Thread f × Thread f,
      p.1 ∈ Y ∩ t ∧ p.2 ∈ Y ∩ t' ∧ p.1.val n = p.2.val n := by
    intro n
    have h1cl : IsClosed ((fun ζ : Thread f => ζ.val n) '' (Y ∩ t)) :=
      ((hYcl.inter ht).isCompact.image (continuous_coord n)).isClosed
    have h2cl : IsClosed ((fun ζ : Thread f => ζ.val n) '' (Y ∩ t')) :=
      ((hYcl.inter ht').isCompact.image (continuous_coord n)).isClosed
    have hcovn : D n ⊆ (fun ζ : Thread f => ζ.val n) '' (Y ∩ t) ∪
        (fun ζ : Thread f => ζ.val n) '' (Y ∩ t') := by
      intro s hs
      obtain ⟨ζ, hζT, hζD, hζn⟩ := exists_thread D hDI hmaps hsurj n hs
      have hζY : (⟨ζ, hζT⟩ : Thread f) ∈ Y := hζD
      rcases hcov hζY with h | h
      · exact Or.inl ⟨⟨ζ, hζT⟩, ⟨hζY, h⟩, hζn⟩
      · exact Or.inr ⟨⟨ζ, hζT⟩, ⟨hζY, h⟩, hζn⟩
    obtain ⟨s, -, ⟨ζ, hζ, hζs⟩, ⟨θ, hθ, hθs⟩⟩ :=
      isPreconnected_closed_iff.mp (hDpc n) _ _ h1cl h2cl hcovn
        ⟨a.val n, haY n, ⟨a, ⟨haY, hat⟩, rfl⟩⟩ ⟨b.val n, hbY n, ⟨b, ⟨hbY, hbt'⟩, rfl⟩⟩
    exact ⟨(ζ, θ), hζ, hθ, hζs.trans hθs.symm⟩
  set Z : ℕ → Set (Thread f × Thread f) := fun n =>
    {p | p.1 ∈ Y ∩ t ∧ p.2 ∈ Y ∩ t' ∧ p.1.val n = p.2.val n} with hZ
  have hZcl : ∀ n, IsClosed (Z n) := by
    intro n
    have : Z n = (Prod.fst ⁻¹' (Y ∩ t)) ∩ (Prod.snd ⁻¹' (Y ∩ t')) ∩
        {p : Thread f × Thread f | p.1.val n = p.2.val n} := by
      ext p
      exact ⟨fun h => ⟨⟨h.1, h.2.1⟩, h.2.2⟩, fun h => ⟨h.1.1, h.1.2, h.2⟩⟩
    rw [this]
    exact (((hYcl.inter ht).preimage continuous_fst).inter
      ((hYcl.inter ht').preimage continuous_snd)).inter
      (isClosed_eq ((continuous_coord n).comp continuous_fst)
        ((continuous_coord n).comp continuous_snd))
  have hZanti : ∀ n, Z (n + 1) ⊆ Z n := fun n p hp =>
    ⟨hp.1, hp.2.1, by
      have h1 := (p.1.property n).2
      have h2 := (p.2.property n).2
      have h3 : p.1.val (n + 1) = p.2.val (n + 1) := hp.2.2
      rw [← h1, ← h2, h3]⟩
  obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed Z hZanti
    (fun n => hpair n) (hZcl 0).isCompact hZcl
  have hp' := mem_iInter.mp hp
  have heq : p.1 = p.2 := Subtype.ext (funext fun n => (hp' n).2.2)
  exact ⟨p.1, (hp' 0).1.1, (hp' 0).1.2, heq ▸ (hp' 0).2.1.2⟩

theorem thread_connected (hT : Tower f) : ConnectedSpace (Thread f) := by
  have hpc : IsPreconnected (univ : Set (Thread f)) := by
    have := lim_isPreconnected hT (fun _ => I01) (fun _ => subset_rfl) (fun _ => isClosed_Icc)
      (fun _ => isPreconnected_Icc) (fun m s _ => hT.mem m s)
      (fun m => (hT.surj m).mono Lmid_subset subset_rfl)
    have hu : Lim f (fun _ => I01) = univ := eq_univ_of_forall fun ζ m => (ζ.property m).1
    rwa [hu] at this
  obtain ⟨ξ, -⟩ := exists_point hT 0 (show (0 : ℝ) ∈ I01 from ⟨le_rfl, zero_le_one⟩)
  exact @ConnectedSpace.mk _ _ ⟨hpc⟩ ⟨ξ⟩

theorem thread_nontrivial (hT : Tower f) : Nontrivial (Thread f) := by
  obtain ⟨ξ, hξ⟩ := exists_point hT 0 (show (0 : ℝ) ∈ I01 from ⟨le_rfl, zero_le_one⟩)
  obtain ⟨η, hη⟩ := exists_point hT 0 (show (1 : ℝ) ∈ I01 from ⟨zero_le_one, le_rfl⟩)
  refine ⟨ξ, η, fun h => ?_⟩
  rw [h, hη] at hξ
  exact one_ne_zero hξ

/-- The inverse limit is indecomposable. -/
theorem indecomposable (hT : Tower f) (A B : Set (Thread f)) (hA : IsClosed A)
    (hB : IsClosed B) (hBc : IsPreconnected B) (hAB : A ∪ B = univ) :
    A = univ ∨ B = univ := by
  by_contra h
  obtain ⟨hA', hB'⟩ := not_or.mp h
  have := thread_compact hT
  have := thread_connected hT
  have := thread_nontrivial hT
  have hPd := Pset_dense hT
  obtain ⟨ξ, hξA, hξP⟩ : (Aᶜ ∩ Pset f).Nonempty :=
    hPd.inter_open_nonempty Aᶜ hA.isOpen_compl (nonempty_compl.mpr hA')
  have hOne : (Aᶜ \ {ξ}).Nonempty := by
    by_contra hem
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hem
    have hsing : Aᶜ = {ξ} := Subset.antisymm hem (singleton_subset_iff.mpr hξA)
    have hclopen : IsClopen ({ξ} : Set (Thread f)) :=
      ⟨isClosed_singleton, hsing ▸ hA.isOpen_compl⟩
    rcases isClopen_iff.mp hclopen with h | h
    · exact (singleton_nonempty ξ).ne_empty h
    · obtain ⟨η, hη⟩ := exists_ne ξ
      have : η ∈ ({ξ} : Set (Thread f)) := h ▸ mem_univ η
      exact hη this
  obtain ⟨η, ⟨hηA, hηne⟩, hηP⟩ := hPd.inter_open_nonempty (Aᶜ \ {ξ})
    (hA.isOpen_compl.sdiff isClosed_singleton) hOne
  have hξB : ξ ∈ B := (hAB ▸ mem_univ ξ : ξ ∈ A ∪ B).resolve_left hξA
  have hηB : η ∈ B := (hAB ▸ mem_univ η : η ∈ A ∪ B).resolve_left hηA
  exact hB' (eq_univ_of_two hT hB hBc hξB hηB hξP hηP (Ne.symm hηne))

end TopologyByExample.OpenProblems.Resolved.KuratowskiComposants
