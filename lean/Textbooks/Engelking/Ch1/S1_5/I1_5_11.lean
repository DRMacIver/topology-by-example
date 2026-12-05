import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_4.I1_4_1
open Set Topology
namespace Engelking

universe u

/-! ### Urysohn's lemma

The indices are the rationals of `[0,1]`, enumerated once and for all. We build open sets
`V r` inductively: at each stage a finite set `F` of indices (always containing `0` and `1`) is
given together with sets `V r` satisfying the book's conditions (1) and (2) on `F`; a new index
is inserted between its nearest neighbours in `F`, exactly as in the book. -/

/-- The rationals of `[0,1]`, used as the index set. -/
abbrev UR := {q : ℚ // 0 ≤ q ∧ q ≤ 1}

/-- The index `0`. -/
def uz : UR := ⟨0, by norm_num⟩

/-- The index `1`. -/
def uo : UR := ⟨1, by norm_num⟩

theorem uz_le (x : UR) : uz ≤ x := by
  show (0 : ℚ) ≤ x.1
  exact x.2.1

theorem le_uo (x : UR) : x ≤ uo := by
  show x.1 ≤ (1 : ℚ)
  exact x.2.2

theorem uz_lt_uo : uz < uo := by
  show (0 : ℚ) < 1
  norm_num

section Urysohn

variable {X : Type u} [TopologicalSpace X]

/-- A finite stage of the construction: `F` contains `0` and `1`, the sets `V r` (`r ∈ F`) are
open, satisfy `closure (V r) ⊆ V s` for `r < s` in `F`, and satisfy `A ⊆ V 0`, `B ⊆ (V 1)ᶜ`. -/
def UGood (A B : Set X) (F : Finset UR) (V : UR → Set X) : Prop :=
  uz ∈ F ∧ uo ∈ F ∧ (∀ r ∈ F, IsOpen (V r)) ∧
    (∀ r ∈ F, ∀ s ∈ F, r < s → closure (V r) ⊆ V s) ∧
    A ⊆ V uz ∧ B ⊆ (V uo)ᶜ

/-- Adding one index to a finite stage: the sets for the old indices are kept, and the new index
`x` gets an open set sandwiched between the closure of its left neighbour and its right
neighbour, using normality. -/
theorem ugood_extend {A B : Set X} (hX : IsNormalSpace X) {F : Finset UR} {V : UR → Set X}
    (h : UGood A B F V) (x : UR) :
    ∃ V' : UR → Set X, UGood A B (insert x F) V' ∧ ∀ r ∈ F, V' r = V r := by
  obtain ⟨h0, h1, hop, hmon, hA, hB⟩ := h
  by_cases hx : x ∈ F
  · refine ⟨V, ?_, fun _ _ => rfl⟩
    rw [Finset.insert_eq_of_mem hx]
    unfold UGood
    exact ⟨h0, h1, hop, hmon, hA, hB⟩
  have hmon' : ∀ a ∈ F, ∀ b ∈ F, a ≤ b → V a ⊆ V b := by
    intro a ha b hb hab
    rcases eq_or_lt_of_le hab with rfl | hlt
    · exact subset_rfl
    · exact subset_closure.trans (hmon a ha b hb hlt)
  have hne : ∀ r ∈ F, r ≠ x := fun r hr e => hx (e ▸ hr)
  have hL : (F.filter (fun r => r < x)).Nonempty :=
    ⟨uz, Finset.mem_filter.2 ⟨h0, lt_of_le_of_ne (uz_le x) (hne uz h0)⟩⟩
  have hR : (F.filter (fun r => x < r)).Nonempty :=
    ⟨uo, Finset.mem_filter.2 ⟨h1, lt_of_le_of_ne (le_uo x) (hne uo h1).symm⟩⟩
  -- the nearest neighbours of `x` in `F`
  obtain ⟨l, hlF, hlx, hle_l⟩ : ∃ l ∈ F, l < x ∧ ∀ r ∈ F, r < x → r ≤ l :=
    ⟨(F.filter (fun r => r < x)).max' hL,
      (Finset.mem_filter.1 (Finset.max'_mem _ hL)).1,
      (Finset.mem_filter.1 (Finset.max'_mem _ hL)).2,
      fun r hr hrx => Finset.le_max' _ r (Finset.mem_filter.2 ⟨hr, hrx⟩)⟩
  obtain ⟨m, hmF, hxm, hge_m⟩ : ∃ m ∈ F, x < m ∧ ∀ r ∈ F, x < r → m ≤ r :=
    ⟨(F.filter (fun r => x < r)).min' hR,
      (Finset.mem_filter.1 (Finset.min'_mem _ hR)).1,
      (Finset.mem_filter.1 (Finset.min'_mem _ hR)).2,
      fun r hr hrx => Finset.min'_le _ r (Finset.mem_filter.2 ⟨hr, hrx⟩)⟩
  -- normality separates `closure (V l)` from `(V m)ᶜ`
  obtain ⟨_, hN⟩ := hX
  have hcl : closure (V l) ⊆ V m := hmon l hlF m hmF (hlx.trans hxm)
  have hdisj : closure (V l) ∩ (V m)ᶜ = ∅ := by
    ext y
    simp only [mem_inter_iff, mem_compl_iff, mem_empty_iff_false, iff_false, not_and, not_not]
    exact fun hy => hcl hy
  obtain ⟨U, W, hUo, hWo, hKU, hCW, hUW⟩ :=
    hN _ _ isClosed_closure (hop m hmF).isClosed_compl hdisj
  have hUWc : U ⊆ Wᶜ := Disjoint.subset_compl_right (disjoint_iff_inter_eq_empty.2 hUW)
  have hclU : closure U ⊆ V m := by
    intro y hy
    by_contra hn
    exact (closure_minimal hUWc hWo.isClosed_compl hy) (hCW hn)
  have hupd : ∀ r ∈ F, Function.update V x U r = V r := fun r hr =>
    Function.update_of_ne (hne r hr) U V
  have hupx : Function.update V x U x = U := Function.update_self x U V
  refine ⟨Function.update V x U, ?_, fun r hr => hupd r hr⟩
  unfold UGood
  refine ⟨Finset.mem_insert_of_mem h0, Finset.mem_insert_of_mem h1, ?_, ?_, ?_, ?_⟩
  · intro r hr
    rcases Finset.mem_insert.1 hr with hr' | hr'
    · rw [hr', hupx]
      exact hUo
    · rw [hupd r hr']
      exact hop r hr'
  · intro r hr s hs hrs
    rcases Finset.mem_insert.1 hr with hr' | hr' <;>
      rcases Finset.mem_insert.1 hs with hs' | hs'
    · rw [hr'] at hrs
      rw [hs'] at hrs
      exact absurd hrs (lt_irrefl _)
    · have hxs : x < s := by
        rw [← hr']
        exact hrs
      rw [hr', hupx, hupd s hs']
      exact hclU.trans (hmon' m hmF s hs' (hge_m s hs' hxs))
    · have hrx : r < x := by
        rw [← hs']
        exact hrs
      rw [hs', hupx, hupd r hr']
      exact (closure_mono (hmon' r hr' l hlF (hle_l r hr' hrx))).trans hKU
    · rw [hupd r hr', hupd s hs']
      exact hmon r hr' s hs' hrs
  · rw [hupd uz h0]
    exact hA
  · rw [hupd uo h1]
    exact hB

/-- One step of the construction, as a non-dependent function on stages. -/
theorem ugood_step {A B : Set X} (hX : IsNormalSpace X) :
    ∀ (p : Finset UR × (UR → Set X)) (x : UR), ∃ q : Finset UR × (UR → Set X),
      UGood A B p.1 p.2 → UGood A B q.1 q.2 ∧ q.1 = insert x p.1 ∧
        ∀ r ∈ p.1, q.2 r = p.2 r := by
  intro p x
  by_cases h : UGood A B p.1 p.2
  · obtain ⟨V', hV'1, hV'2⟩ := ugood_extend hX h x
    exact ⟨(insert x p.1, V'), fun _ => ⟨hV'1, rfl, hV'2⟩⟩
  · exact ⟨p, fun h' => absurd h' h⟩

/-- The set of rationals `r` (as reals) with `x ∈ V r`. -/
def uSet (V : UR → Set X) (x : X) : Set ℝ :=
  {s | ∃ r : UR, x ∈ V r ∧ ((r.1 : ℚ) : ℝ) = s}

end Urysohn

/-- Engelking 1.5.11 (Urysohn's lemma). In a normal space, any two disjoint closed sets are
separated by a continuous function into the unit interval. -/
theorem exists_separates_of_isNormalSpace (X : Type u) [TopologicalSpace X]
    (hX : IsNormalSpace X) (A B : Set X) (hA : IsClosed A) (hB : IsClosed B)
    (hAB : A ∩ B = ∅) :
    ∃ f : X → unitInterval, Separates f A B := by
  classical
  -- Stage 0: `V 0 = U` and `V 1 = X \ B`, where `A ⊆ U` and `closure U ⊆ X \ B`.
  obtain ⟨_, hN⟩ := id hX
  obtain ⟨U, W, hUo, hWo, hAU, hBW, hUW⟩ := hN A B hA hB hAB
  have hcl0 : closure U ⊆ Bᶜ :=
    (closure_minimal (Disjoint.subset_compl_right (disjoint_iff_inter_eq_empty.2 hUW))
      hWo.isClosed_compl).trans (compl_subset_compl.2 hBW)
  have hzo : uz ≠ uo := ne_of_lt uz_lt_uo
  obtain ⟨V0, hV0⟩ : ∃ V0 : UR → Set X, UGood A B {uz, uo} V0 := by
    refine ⟨fun r => if r = uo then Bᶜ else U, ?_⟩
    unfold UGood
    refine ⟨Finset.mem_insert_self _ _, Finset.mem_insert_of_mem (Finset.mem_singleton_self _),
      ?_, ?_, ?_, ?_⟩
    · intro r _
      dsimp only
      split_ifs
      · exact hB.isOpen_compl
      · exact hUo
    · intro r hr s hs hrs
      simp only [Finset.mem_insert, Finset.mem_singleton] at hr hs
      rcases hr with rfl | rfl <;> rcases hs with rfl | rfl
      · exact absurd hrs (lt_irrefl _)
      · dsimp only
        rw [ite_eq_right hzo, ite_eq_left rfl]
        exact hcl0
      · exact absurd hrs (not_lt.2 uz_lt_uo.le)
      · exact absurd hrs (lt_irrefl _)
    · dsimp only
      rw [ite_eq_right hzo]
      exact hAU
    · dsimp only
      rw [ite_eq_left rfl, compl_compl]
  -- Successive stages, adding the rationals of `[0,1]` one at a time.
  have hstepEx := ugood_step (A := A) (B := B) hX
  choose step hstep using hstepEx
  have : Nonempty UR := ⟨uz⟩
  obtain ⟨e, he⟩ := exists_surjective_nat UR
  obtain ⟨seq, hseq0, hseqS⟩ : ∃ seq : ℕ → Finset UR × (UR → Set X),
      seq 0 = ({uz, uo}, V0) ∧ ∀ n, seq (n + 1) = step (seq n) (e n) :=
    ⟨fun n => Nat.rec (motive := fun _ => Finset UR × (UR → Set X)) ({uz, uo}, V0)
        (fun k p => step p (e k)) n, rfl, fun n => rfl⟩
  have hgood : ∀ n, UGood A B (seq n).1 (seq n).2 := by
    intro n
    induction n with
    | zero =>
      rw [hseq0]
      exact hV0
    | succ n ih =>
      rw [hseqS n]
      exact (hstep (seq n) (e n) ih).1
  have hgood' : ∀ n, (∀ r ∈ (seq n).1, IsOpen ((seq n).2 r)) ∧
      (∀ r ∈ (seq n).1, ∀ s ∈ (seq n).1, r < s → closure ((seq n).2 r) ⊆ (seq n).2 s) ∧
      A ⊆ (seq n).2 uz ∧ B ⊆ ((seq n).2 uo)ᶜ := fun n => by
    obtain ⟨_, _, h3, h4, h5, h6⟩ := hgood n
    exact ⟨h3, h4, h5, h6⟩
  have hFsub : ∀ n, (seq n).1 ⊆ (seq (n + 1)).1 := by
    intro n
    obtain ⟨_, hq1, _⟩ := hstep (seq n) (e n) (hgood n)
    rw [hseqS n, hq1]
    exact Finset.subset_insert _ _
  have hVstep : ∀ n r, r ∈ (seq n).1 → (seq (n + 1)).2 r = (seq n).2 r := by
    intro n r hr
    obtain ⟨_, _, hq3⟩ := hstep (seq n) (e n) (hgood n)
    rw [hseqS n]
    exact hq3 r hr
  have hFle : ∀ n m, n ≤ m → (seq n).1 ⊆ (seq m).1 := by
    intro n m hnm
    induction m, hnm using Nat.le_induction with
    | base => exact subset_rfl
    | succ k _ ih => exact ih.trans (hFsub k)
  have hVle : ∀ n m, n ≤ m → ∀ r ∈ (seq n).1, (seq m).2 r = (seq n).2 r := by
    intro n m hnm
    induction m, hnm using Nat.le_induction with
    | base => intro r _; rfl
    | succ k hk ih =>
      intro r hr
      exact (hVstep k r (hFle n k hk hr)).trans (ih r hr)
  have hcov : ∀ r : UR, ∃ n, r ∈ (seq n).1 := by
    intro r
    obtain ⟨n, rfl⟩ := he r
    refine ⟨n + 1, ?_⟩
    rw [hseqS n, (hstep (seq n) (e n) (hgood n)).2.1]
    exact Finset.mem_insert_self _ _
  choose idx hidx using hcov
  -- the global family `V`
  obtain ⟨V, hVdef⟩ : ∃ V : UR → Set X, ∀ r, V r = (seq (idx r)).2 r :=
    ⟨fun r => (seq (idx r)).2 r, fun r => rfl⟩
  have hVk : ∀ r n, r ∈ (seq n).1 → V r = (seq n).2 r := by
    intro r n hn
    rw [hVdef r]
    rcases le_total (idx r) n with h | h
    · exact (hVle (idx r) n h r (hidx r)).symm
    · exact hVle n (idx r) h r hn
  have hVopen : ∀ r, IsOpen (V r) := by
    intro r
    rw [hVdef r]
    exact (hgood' (idx r)).1 r (hidx r)
  have hVmono : ∀ r s : UR, r < s → closure (V r) ⊆ V s := by
    intro r s hrs
    have hr' : r ∈ (seq (idx r + idx s)).1 := hFle (idx r) _ (Nat.le_add_right _ _) (hidx r)
    have hs' : s ∈ (seq (idx r + idx s)).1 := hFle (idx s) _ (Nat.le_add_left _ _) (hidx s)
    rw [hVk r _ hr', hVk s _ hs']
    exact (hgood' (idx r + idx s)).2.1 r hr' s hs' hrs
  have hVsub : ∀ r s : UR, r ≤ s → V r ⊆ V s := by
    intro r s hrs
    rcases eq_or_lt_of_le hrs with rfl | hlt
    · exact subset_rfl
    · exact subset_closure.trans (hVmono r s hlt)
  have hVA : A ⊆ V uz := by
    rw [hVdef uz]
    exact (hgood' (idx uz)).2.2.1
  have hVB : B ⊆ (V uo)ᶜ := by
    rw [hVdef uo]
    exact (hgood' (idx uo)).2.2.2
  -- the real-valued function
  obtain ⟨g, hg⟩ : ∃ g : X → ℝ, ∀ x, g x = if x ∈ V uo then sInf (uSet V x) else 1 :=
    ⟨fun x => if x ∈ V uo then sInf (uSet V x) else 1, fun x => rfl⟩
  have hbdd : ∀ x, BddBelow (uSet V x) := fun x => ⟨0, by
    rintro s ⟨r, -, rfl⟩
    exact_mod_cast r.2.1⟩
  have hle : ∀ x (r : UR), x ∈ V r → sInf (uSet V x) ≤ ((r.1 : ℚ) : ℝ) :=
    fun x r hx => csInf_le (hbdd x) ⟨r, hx, rfl⟩
  have hnn : ∀ x, x ∈ V uo → 0 ≤ sInf (uSet V x) := fun x _ =>
    Real.sInf_nonneg (by
      rintro s ⟨r, -, rfl⟩
      exact_mod_cast r.2.1)
  have hup : ∀ x, x ∈ V uo → sInf (uSet V x) ≤ 1 := fun x hx =>
    (hle x uo hx).trans (by exact_mod_cast uo.2.2)
  have hg01 : ∀ x, 0 ≤ g x ∧ g x ≤ 1 := by
    intro x
    rw [hg x]
    split_ifs with hx
    · exact ⟨hnn x hx, hup x hx⟩
    · norm_num
  -- continuity, through the open rays
  have hIio : ∀ a : ℝ, IsOpen (g ⁻¹' Iio a) := by
    intro a
    by_cases ha : 1 < a
    · have : g ⁻¹' Iio a = univ := eq_univ_of_forall fun x => lt_of_le_of_lt (hg01 x).2 ha
      rw [this]
      exact isOpen_univ
    · push Not at ha
      have : g ⁻¹' Iio a = ⋃ r : UR, ⋃ (_ : ((r.1 : ℚ) : ℝ) < a), V r := by
        ext x
        simp only [mem_preimage, mem_Iio, mem_iUnion]
        constructor
        · intro hx
          by_cases hxo : x ∈ V uo
          · rw [hg x, ite_eq_left hxo] at hx
            have hne : (uSet V x).Nonempty := ⟨((uo.1 : ℚ) : ℝ), uo, hxo, rfl⟩
            obtain ⟨s, ⟨r, hxr, rfl⟩, hs⟩ := exists_lt_of_csInf_lt hne hx
            exact ⟨r, hs, hxr⟩
          · rw [hg x, ite_eq_right hxo] at hx
            linarith
        · rintro ⟨r, hr, hxr⟩
          have hxo : x ∈ V uo := hVsub r uo (le_uo r) hxr
          rw [hg x, ite_eq_left hxo]
          exact (hle x r hxr).trans_lt hr
      rw [this]
      exact isOpen_iUnion fun r => isOpen_iUnion fun _ => hVopen r
  have hIoi : ∀ b : ℝ, IsOpen (g ⁻¹' Ioi b) := by
    intro b
    by_cases hb : b < 0
    · have : g ⁻¹' Ioi b = univ := eq_univ_of_forall fun x => lt_of_lt_of_le hb (hg01 x).1
      rw [this]
      exact isOpen_univ
    · push Not at hb
      have : g ⁻¹' Ioi b = ⋃ r : UR, ⋃ (_ : b < ((r.1 : ℚ) : ℝ)), (closure (V r))ᶜ := by
        ext x
        simp only [mem_preimage, mem_Ioi, mem_iUnion]
        constructor
        · intro hx
          by_cases hxo : x ∈ V uo
          · rw [hg x, ite_eq_left hxo] at hx
            obtain ⟨q1, hq1b, hq1h⟩ := exists_rat_btwn hx
            have h0q1 : (0 : ℚ) ≤ q1 := by exact_mod_cast (hb.trans hq1b.le)
            have h1q1 : q1 ≤ 1 := by exact_mod_cast (hq1h.le.trans (hup x hxo))
            obtain ⟨q2, hq2a, hq2b⟩ := exists_rat_btwn hq1h
            have h0q2 : (0 : ℚ) ≤ q2 := by exact_mod_cast ((hb.trans hq1b.le).trans hq2a.le)
            have h1q2 : q2 ≤ 1 := by exact_mod_cast (hq2b.le.trans (hup x hxo))
            refine ⟨⟨q1, h0q1, h1q1⟩, hq1b, fun hcl => ?_⟩
            have hlt : (⟨q1, h0q1, h1q1⟩ : UR) < ⟨q2, h0q2, h1q2⟩ := by
              show q1 < q2
              exact_mod_cast hq2a
            have hx2 : x ∈ V ⟨q2, h0q2, h1q2⟩ := hVmono _ _ hlt hcl
            exact absurd (hle x ⟨q2, h0q2, h1q2⟩ hx2) (not_le.2 hq2b)
          · rw [hg x, ite_eq_right hxo] at hx
            obtain ⟨q, hqb, hq1⟩ := exists_rat_btwn hx
            have h0q : (0 : ℚ) ≤ q := by exact_mod_cast (hb.trans hqb.le)
            have h1q : q ≤ 1 := by exact_mod_cast hq1.le
            have hlt : (⟨q, h0q, h1q⟩ : UR) < uo := by
              show q < 1
              exact_mod_cast hq1
            refine ⟨⟨q, h0q, h1q⟩, hqb, fun hcl => hxo ?_⟩
            exact hVmono _ _ hlt hcl
        · rintro ⟨r, hbr, hxr⟩
          rw [hg x]
          by_cases hxo : x ∈ V uo
          · rw [ite_eq_left hxo]
            refine lt_of_lt_of_le hbr (le_csInf ⟨((uo.1 : ℚ) : ℝ), uo, hxo, rfl⟩ ?_)
            rintro s ⟨r', hxr', rfl⟩
            by_contra hlt
            push Not at hlt
            have hr'r : r' < r := by exact_mod_cast hlt
            exact hxr (subset_closure (hVmono r' r hr'r (subset_closure hxr')))
          · rw [ite_eq_right hxo]
            have hr1 : ((r.1 : ℚ) : ℝ) ≤ 1 := by exact_mod_cast r.2.2
            exact lt_of_lt_of_le hbr hr1
      rw [this]
      exact isOpen_iUnion fun r => isOpen_iUnion fun _ => isClosed_closure.isOpen_compl
  have hgc : Continuous g := OrderTopology.continuous_iff.2 fun a => ⟨hIoi a, hIio a⟩
  refine ⟨fun x => ⟨g x, hg01 x⟩, ?_⟩
  unfold Separates
  refine ⟨hgc.subtype_mk hg01, ?_, ?_⟩
  · intro x hx
    apply Subtype.ext
    have hxz : x ∈ V uz := hVA hx
    have hxo : x ∈ V uo := hVsub uz uo uz_lt_uo.le hxz
    have h1 : sInf (uSet V x) ≤ 0 := (hle x uz hxz).trans (by norm_num [uz])
    show g x = 0
    rw [hg x, ite_eq_left hxo]
    exact le_antisymm h1 (hnn x hxo)
  · intro x hx
    apply Subtype.ext
    have hxo : x ∉ V uo := hVB hx
    show g x = 1
    rw [hg x, ite_eq_right hxo]

end Engelking
