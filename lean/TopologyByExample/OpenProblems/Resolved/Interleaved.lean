/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.QSetPowers

/-!
# Interleaved sequences of countable ordinals

Fix distinct points `x α` of the Cantor set, `α < ω₁`. Two sequences `a` and `b` of countable
ordinals are linked at `n` if they have different first terms, `x (a i)` and `x (b i)` agree
in the first `n` bits for `i < n`, and `a i < b (i + 1)` and `b i < a (i + 1)` for `i + 1 < n`.

* `exists_linked`: for every function `K` from sequences to `ℕ` there are increasing sequences
  `a` and `b` that are linked at some `n` with `K a ≤ n` and `K b ≤ n`. This is a theorem of ZFC.
* `exists_radii`: under Martin's axiom for `σ`-centred posets and the failure of the continuum
  hypothesis, if `C` is a closed discrete set of increasing sequences, then there are `k h` for
  `h ∈ C` and `l g` for all increasing `g` such that no sequences `a` and `b` that agree with `h`
  below `k h` and with `g` below `l g` are linked at any `n ≥ k h, l g`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.Interleaved

open QSetPowers

/-- Two sequences agree below `k`. -/
@[expose] public def Agree (k : ℕ) (f g : ℕ → OmegaOne) : Prop := ∀ i < k, f i = g i

/-- Two sequences with different first terms are close and interleaved below `n`. -/
@[expose] public def Linked (x : OmegaOne → ℕ → Bool) (n : ℕ) (a b : ℕ → OmegaOne) : Prop :=
  a 0 ≠ b 0 ∧ Close x n n a b ∧ ∀ j, j + 1 < n → a j < b (j + 1) ∧ b j < a (j + 1)

public theorem Agree.mono {k k' : ℕ} {f g : ℕ → OmegaOne} (h : Agree k f g) (hk : k' ≤ k) :
    Agree k' f g := fun i hi ↦ h i (hi.trans_le hk)

public theorem Agree.symm {k : ℕ} {f g : ℕ → OmegaOne} (h : Agree k f g) : Agree k g f :=
  fun i hi ↦ (h i hi).symm

public theorem Agree.trans {k : ℕ} {f g h : ℕ → OmegaOne} (h₁ : Agree k f g) (h₂ : Agree k g h) :
    Agree k f h := fun i hi ↦ (h₁ i hi).trans (h₂ i hi)

public theorem Linked.symm {x : OmegaOne → ℕ → Bool} {n : ℕ} {a b : ℕ → OmegaOne}
    (h : Linked x n a b) : Linked x n b a :=
  ⟨h.1.symm, h.2.1.symm, fun j hj ↦ (h.2.2 j hj).symm⟩

/-! ### Linked sequences for every function -/

section Exists

variable (x : OmegaOne → ℕ → Bool) (K : (ℕ → OmegaOne) → ℕ)

/-- The first `m` bits of `x β`, coded by a natural number. -/
private def code (m : ℕ) (β : OmegaOne) : ℕ := Encodable.encode (List.ofFn fun i : Fin m ↦ x β i)

private theorem eq_of_code {m : ℕ} {β γ : OmegaOne} (h : code x m β = code x m γ) :
    ∀ n < m, x β n = x γ n := fun n hn ↦
  congrFun (List.ofFn_injective (Encodable.encode_injective h)) ⟨n, hn⟩

/-- The finite sequence given by the first `j` terms of `s` has uncountably many extensions of the
types `t`, repeatedly `r` times, that end below a sequence with `K`-value at most `m`. -/
private def Big (m : ℕ) (t : List ℕ) : ℕ → ℕ → (ℕ → OmegaOne) → Prop
  | 0, _, s => ∃ f, StrictMono f ∧ Agree m f s ∧ K f ≤ m
  | r + 1, j, s => ¬ {β | code x m β = t.getD j 0 ∧ Big m t r (j + 1) (update s j β)}.Countable

private theorem exists_big : ∃ m, 1 ≤ m ∧ ∃ t, Big x K m t m 0 fun _ ↦ ⊥ := by
  classical
  by_contra! hcon
  let Inv (j : ℕ) (s : ℕ → OmegaOne) : Prop := ∀ m, 1 ≤ m → j ≤ m → ∀ t : List ℕ,
    (∀ i < j, code x m (s i) = t.getD i 0) → ¬ Big x K m t (m - j) j s
  have step (j : ℕ) (s : ℕ → OmegaOne) (hs : Inv j s) :
      ∃ β, (∀ i < j, s i < β) ∧ Inv (j + 1) (update s j β) := by
    let bad (p : ℕ × List ℕ) : Set OmegaOne := {β | (1 ≤ p.1 ∧ j + 1 ≤ p.1 ∧
      ∀ i < j, code x p.1 (s i) = p.2.getD i 0) ∧ code x p.1 β = p.2.getD j 0 ∧
        Big x K p.1 p.2 (p.1 - (j + 1)) (j + 1) (update s j β)}
    have hbad p : (bad p).Countable := by
      by_cases hp : 1 ≤ p.1 ∧ j + 1 ≤ p.1 ∧ ∀ i < j, code x p.1 (s i) = p.2.getD i 0
      · have h := hs p.1 hp.1 (Nat.le_of_succ_le hp.2.1) p.2 hp.2.2
        rw [show p.1 - j = p.1 - (j + 1) + 1 by omega, Big, not_not] at h
        exact h.mono fun β hβ ↦ hβ.2
      · exact countable_empty.mono fun β hβ ↦ hp hβ.1
    have hc : ((⋃ p, bad p) ∪ ⋃ i ∈ Iio j, Iic (s i)).Countable :=
      (countable_iUnion hbad).union
        ((finite_Iio j).countable.biUnion fun i _ ↦ OmegaOne.countable_Iic _)
    obtain ⟨β, hβ⟩ : ∃ β, β ∉ (⋃ p, bad p) ∪ ⋃ i ∈ Iio j, Iic (s i) := by
      by_contra! h
      exact not_countable_univ (hc.mono fun β _ ↦ h β)
    rw [mem_union, not_or] at hβ
    refine ⟨β, fun i hi ↦ not_le.mp fun h ↦ hβ.2 (mem_biUnion (mem_Iio.mpr hi) h), ?_⟩
    intro m hm hj t ht hB
    refine hβ.1 (mem_iUnion.mpr ⟨(m, t), ⟨hm, hj, fun i hi ↦ ?_⟩, ?_, hB⟩)
    · simpa [update_of_ne hi.ne] using ht i (by omega)
    · simpa using ht j (by omega)
  choose! β hβ using step
  let s : ℕ → ℕ → OmegaOne := fun j ↦ Nat.rec (fun _ ↦ ⊥) (fun j sj ↦ update sj j (β j sj)) j
  have hs j : s (j + 1) = update (s j) j (β j (s j)) := rfl
  have hInv j : Inv j (s j) := by
    induction j with
    | zero => exact fun m hm _ t _ ↦ hcon m hm t
    | succ j ih => exact (hβ j _ ih).2
  let f i := β i (s i)
  have hsf j : ∀ i < j, s j i = f i := by
    induction j with
    | zero => exact fun i hi ↦ (Nat.not_lt_zero i hi).elim
    | succ j ih =>
      intro i hi
      rw [hs]
      obtain rfl | h := eq_or_ne i j
      · simp [f]
      · rw [update_of_ne h, ih i (by omega)]
  have hf : StrictMono f := strictMono_nat_of_lt_succ fun i ↦ by
    rw [← hsf (i + 1) i (Nat.lt_succ_self i)]
    exact (hβ (i + 1) _ (hInv _)).1 i (Nat.lt_succ_self i)
  let m := max (K f) 1
  refine hInv m m (le_max_right _ _) le_rfl ((List.range m).map fun i ↦ code x m (f i))
    (fun i hi ↦ ?_) ?_
  · rw [hsf m i hi]
    simp [List.getD_eq_getElem?_getD, hi]
  · rw [Nat.sub_self]
    exact ⟨f, hf, fun i hi ↦ (hsf m i hi).symm, le_max_left _ _⟩

private theorem exists_pair {m : ℕ} {t : List ℕ} (hm : 1 ≤ m) (r : ℕ) :
    ∀ (j : ℕ) (s s' : ℕ → OmegaOne), r + j = m → Big x K m t r j s → Big x K m t r j s' →
      (1 ≤ j → s 0 ≠ s' 0) → (∀ i < j, code x m (s i) = code x m (s' i)) →
      (∀ i, i + 1 < j → s i < s' (i + 1) ∧ s' i < s (i + 1)) →
      ∃ a b, StrictMono a ∧ StrictMono b ∧ K a ≤ m ∧ K b ≤ m ∧ Linked x m a b := by
  induction r with
  | zero =>
    rintro j s s' hj ⟨a, ha, has, hKa⟩ ⟨b, hb, hbs, hKb⟩ h0 h1 h2
    obtain rfl : j = m := by omega
    refine ⟨a, b, ha, hb, hKa, hKb, ?_, fun i hi n hn ↦ ?_, fun i hi ↦ ?_⟩
    · rw [has 0 hm, hbs 0 hm]
      exact h0 hm
    · rw [has i hi, hbs i hi]
      exact eq_of_code x (h1 i hi) n hn
    · rw [has i (by omega), hbs i (by omega), has _ hi, hbs _ hi]
      exact h2 i hi
  | succ r ih =>
    intro j s s' hj hs hs' h0 h1 h2
    have hc : (⋃ i ∈ Iio j, (Iic (s i) ∪ Iic (s' i))).Countable :=
      (finite_Iio j).countable.biUnion fun i _ ↦
        (OmegaOne.countable_Iic _).union (OmegaOne.countable_Iic _)
    have pick {S T : Set OmegaOne} (hS : ¬ S.Countable) (hT : T.Countable) : ∃ β ∈ S, β ∉ T := by
      by_contra! h
      exact hS (hT.mono h)
    obtain ⟨β, ⟨hβt, hβ⟩, hβs⟩ := pick hs hc
    obtain ⟨γ, ⟨hγt, hγ⟩, hγs⟩ := pick hs' (hc.insert β)
    rw [mem_insert_iff, not_or] at hγs
    have hlt {δ} (hδ : δ ∉ ⋃ i ∈ Iio j, (Iic (s i) ∪ Iic (s' i))) i (hi : i < j) :
        s i < δ ∧ s' i < δ :=
      ⟨not_le.mp fun h ↦ hδ (mem_biUnion (mem_Iio.mpr hi) (.inl h)),
        not_le.mp fun h ↦ hδ (mem_biUnion (mem_Iio.mpr hi) (.inr h))⟩
    refine ih (j + 1) _ _ (by omega) hβ hγ (fun _ ↦ ?_) (fun i hi ↦ ?_) fun i hi ↦ ?_
    · obtain rfl | hj' := Nat.eq_zero_or_pos j
      · simpa using Ne.symm hγs.1
      · rw [update_of_ne hj'.ne, update_of_ne hj'.ne]
        exact h0 hj'
    · obtain rfl | h := eq_or_ne i j
      · simp [hβt, hγt]
      · rw [update_of_ne h, update_of_ne h]
        exact h1 i (by omega)
    · rw [update_of_ne (show i ≠ j by omega), update_of_ne (show i ≠ j by omega)]
      obtain rfl | h := eq_or_ne (i + 1) j
      · simpa using ⟨(hlt hγs.2 i (Nat.lt_succ_self i)).1, (hlt hβs i (Nat.lt_succ_self i)).2⟩
      · rw [update_of_ne h, update_of_ne h]
        exact h2 i (by omega)

/-- For every function `K` there are increasing sequences that are linked at some `n` not less than
their `K`-values. -/
public theorem exists_linked : ∃ a b n, StrictMono a ∧ StrictMono b ∧ K a ≤ n ∧ K b ≤ n ∧
    Linked x n a b := by
  obtain ⟨m, hm, t, ht⟩ := exists_big x K
  obtain ⟨a, b, ha, hb, hKa, hKb, h⟩ := exists_pair x K hm m 0 _ _ rfl ht ht (by omega)
    (by omega) (by omega)
  exact ⟨a, b, m, ha, hb, hKa, hKb, h⟩

end Exists

/-! ### Colouring intervals -/

/-- If only countably many intervals `(A h, B h)`, `h ∈ H`, begin below each countable ordinal,
then the intervals have a colouring with countably many colours that is injective on the
intervals containing any given ordinal. -/
private theorem exists_colouring {T : Type} {H : Set T} {A B : T → OmegaOne}
    (hA : ∀ η, {h ∈ H | A h < η}.Countable) :
    ∃ ν : T → ℕ, ∀ η, InjOn ν {h ∈ H | A h < η ∧ η < B h} := by
  classical
  have hup (η : OmegaOne) : ∃ δ, η < δ ∧ ∀ h ∈ H, A h < η → B h < δ := by
    obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable (((hA η).image B).insert η)
    obtain ⟨δ', hδ'⟩ := exists_gt δ
    exact ⟨δ', (hδ (mem_insert _ _)).trans_lt hδ', fun h hh hη ↦
      (hδ (mem_insert_of_mem _ (mem_image_of_mem B ⟨hh, hη⟩))).trans_lt hδ'⟩
  choose up hup hupB using hup
  let Closed (δ : OmegaOne) : Prop := ∀ h ∈ H, A h < δ → B h ≤ δ
  have hcl (η : OmegaOne) : ∃ δ, η < δ ∧ Closed δ := by
    let d (n : ℕ) := up^[n + 1] η
    have hd n : d (n + 1) = up (d n) := iterate_succ_apply' up (n + 1) η
    have hb : BddAbove (range d) := OmegaOne.bddAbove_of_countable (countable_range d)
    have hw : ({δ | ∀ n, d n ≤ δ} : Set OmegaOne).Nonempty :=
      hb.imp fun δ hδ n ↦ hδ (mem_range_self n)
    let δ := wellFounded_lt.min _ hw
    have hδ : ∀ n, d n ≤ δ := wellFounded_lt.min_mem _ hw
    refine ⟨δ, (hup η).trans_le (hδ 0), fun h hh hlt ↦ ?_⟩
    have : ∃ n, A h < d n := by
      by_contra! hn
      exact wellFounded_lt.not_lt_min _ hn hlt
    obtain ⟨n, hn⟩ := this
    exact ((hupB _ h hh hn).trans_eq (hd n).symm).le.trans (hδ (n + 1))
  let D (h : T) : OmegaOne := wellFounded_lt.min {δ | A h < δ ∧ Closed δ} (hcl _)
  have hD h : A h < D h ∧ Closed (D h) := wellFounded_lt.min_mem {δ | A h < δ ∧ Closed δ} (hcl _)
  have hDmin h δ (hδ : A h < δ ∧ Closed δ) : D h ≤ δ :=
    not_lt.mp (wellFounded_lt.not_lt_min {δ | A h < δ ∧ Closed δ} hδ)
  choose ι hι using fun δ ↦ countable_iff_exists_injOn.mp (hA δ)
  refine ⟨fun h ↦ ι (D h) h, fun η h hh h' hh' he ↦ ?_⟩
  have key {h h'} (hh : h ∈ {h ∈ H | A h < η ∧ η < B h}) (hh' : h' ∈ {h ∈ H | A h < η ∧ η < B h}) :
      D h' ≤ D h := by
    refine hDmin h' _ ⟨?_, (hD h).2⟩
    exact hh'.2.1.trans (hh.2.2.trans_le ((hD h).2 h hh.1 (hD h).1))
  have hDD : D h = D h' := le_antisymm (key hh' hh) (key hh hh')
  dsimp only at he
  rw [← hDD] at he
  exact hι (D h) ⟨hh.1, (hD h).1⟩ ⟨hh'.1, hDD ▸ (hD h').1⟩ he

/-! ### Neighbourhoods of a closed discrete set -/

/-- Under Martin's axiom, a closed discrete set of increasing sequences has neighbourhoods that are
not linked to small neighbourhoods of any increasing sequence. -/
public theorem exists_radii (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hCH : ¬ Cardinal.continuum.{0} = Cardinal.aleph 1) {x : OmegaOne → ℕ → Bool}
    (hx : Injective x) {C : Set (ℕ → OmegaOne)} (hC : ∀ h ∈ C, StrictMono h)
    {c : (ℕ → OmegaOne) → ℕ} (hc : ∀ g, StrictMono g → ∀ h ∈ C, Agree (c g) h g → h = g) :
    ∃ k l : (ℕ → OmegaOne) → ℕ, ∀ h ∈ C, ∀ g, StrictMono g → ∀ a b n, Agree (k h) a h →
      Agree (l g) b g → k h ≤ n → l g ≤ n → ¬ Linked x n a b := by
  classical
  -- Neighbourhoods separating the nodes with at least two extensions from the others.
  let S (m : ℕ) (f : ℕ → OmegaOne) : Prop := ∃ h ∈ C, Agree m h f ∧ m < c h
  have hS m : Depends m (S m) := fun f g hfg ↦ propext
    ⟨fun ⟨h, hh, ha, hm⟩ ↦ ⟨h, hh, ha.trans hfg, hm⟩,
      fun ⟨h, hh, ha, hm⟩ ↦ ⟨h, hh, ha.trans (Agree.symm hfg), hm⟩⟩
  choose r hr using fun m ↦ exists_separating hMA hCH hx mk_omegaOne m (hS m)
  -- Colours for the members of `C` with given `c h`.
  have hcount (m : ℕ) (η : OmegaOne) : {h ∈ {h ∈ C | c h = m + 1} | h m < η}.Countable := by
    have : Countable (Iio η) := (OmegaOne.countable_Iio η).to_subtype
    let e : (ℕ → OmegaOne) → Fin (m + 1) → Option (Iio η) := fun h i ↦
      if hi : h i < η then some ⟨h i, hi⟩ else none
    refine MapsTo.countable_of_injOn (f := e) (t := univ) (fun _ _ ↦ mem_univ _) ?_
      countable_univ
    rintro h ⟨⟨hh, hch⟩, hη⟩ h' ⟨⟨hh', hch'⟩, hη'⟩ he
    refine (hc h (hC h hh) h' hh' fun i hi ↦ ?_).symm
    have h1 : h i < η := ((hC h hh).monotone (by omega : i ≤ m)).trans_lt hη
    have h2 : h' i < η := ((hC h' hh').monotone (by omega : i ≤ m)).trans_lt hη'
    have h3 := congrFun he ⟨i, by omega⟩
    simp only [e, dite_eq_left h1, dite_eq_left h2, Option.some.injEq, Subtype.mk.injEq] at h3
    exact h3.symm
  choose ν hν using fun m ↦ exists_colouring (H := {h ∈ C | c h = m + 1}) (A := fun h ↦ h m)
    (B := fun h ↦ h (m + 2)) (hcount m)
  let μ (m : ℕ) (f : ℕ → OmegaOne) : ℕ :=
    if h : ∃ h ∈ C, c h = m + 1 ∧ Agree (m + 1) h f then ν m h.choose else 0
  have hμ m : Depends (m + 1) (μ m) := fun f g hfg ↦ by
    have : (fun h ↦ h ∈ C ∧ c h = m + 1 ∧ Agree (m + 1) h f) =
        fun h ↦ h ∈ C ∧ c h = m + 1 ∧ Agree (m + 1) h g := by
      funext h
      exact propext (and_congr_right fun _ ↦ and_congr_right fun _ ↦
        ⟨fun h ↦ h.trans hfg, fun h ↦ h.trans (Agree.symm hfg)⟩)
    simp only [μ, this]
  have hμν {m h} (hh : h ∈ C) (hch : c h = m + 1) : μ m h = ν m h := by
    have hex : ∃ h' ∈ C, c h' = m + 1 ∧ Agree (m + 1) h' h := ⟨h, hh, hch, fun _ _ ↦ rfl⟩
    have h1 := hex.choose_spec
    simp only [μ, dite_eq_left hex]
    rw [hc h (hC h hh) _ h1.1 (by rw [hch]; exact h1.2.2)]
  choose κ N hN using fun m ↦ (exists_pointFinite hMA hCH hx mk_omegaOne (m + 1) (hμ m)).imp
    fun _ h ↦ Classical.axiomOfChoice h
  -- The finitely many remaining members of `C` for given `g`.
  let F (g : ℕ → OmegaOne) : Set (ℕ → OmegaOne) := {h ∈ C | c h = 0} ∪
    ⋃ m ∈ Iio (c g), {h ∈ {h ∈ C | c h = m + 1} | h m < g (m + 1) ∧ g (m + 1) < h (m + 2)} ∩
      {h | ν m h < N m g}
  have hF g : (F g).Finite := by
    refine Finite.union ?_ ((finite_Iio _).biUnion fun m _ ↦ ?_)
    · refine Subsingleton.finite ?_
      rintro h ⟨hh, h0⟩ h' ⟨hh', -⟩
      exact (hc h (hC h hh) h' hh' (by rw [h0]; exact fun i hi ↦ (Nat.not_lt_zero i hi).elim)).symm
    · refine Finite.of_finite_image ((finite_Iio (N m g)).subset ?_)
        ((hν m (g (m + 1))).mono inter_subset_left)
      rintro _ ⟨h, hh, rfl⟩
      exact hh.2
  have hd (h g : ℕ → OmegaOne) : ∃ d, h 0 ≠ g 0 → ¬ Close x 1 d h g := by
    by_cases h0 : h 0 = g 0
    · exact ⟨0, fun h ↦ (h h0).elim⟩
    · obtain ⟨p, hp⟩ := ne_iff.mp (hx.ne h0)
      exact ⟨p + 1, fun _ h ↦ hp (h 0 Nat.one_pos p (Nat.lt_succ_self p))⟩
  choose d hd using hd
  let k h := (c h + 2) ⊔ ((Finset.range (c h)).sup fun m ↦ r m h) ⊔ κ (c h - 1) h
  let l g := (c g + 2) ⊔ r (c g) g ⊔ (hF g).toFinset.sup fun h ↦ d h g
  refine ⟨k, l, fun h hh g hg a b n ha hb hkn hln hL ↦ ?_⟩
  have hk1 : c h + 2 ≤ k h := le_sup_left.trans le_sup_left
  have hl1 : c g + 2 ≤ l g := le_sup_left.trans le_sup_left
  have h0 : h 0 ≠ g 0 := by
    rw [← ha 0 (by omega), ← hb 0 (by omega)]
    exact hL.1
  have hclose m (h1 : m ≤ k h) (h2 : m ≤ l g) : Close x m n h g := fun i hi p hp ↦ by
    rw [← ha i (by omega), ← hb i (by omega)]
    exact hL.2.1 i (by omega) p hp
  obtain hlt | hle := lt_or_ge (c g) (c h)
  · refine hr (c g) h g ⟨h, hh, fun _ _ ↦ rfl, hlt⟩ ?_
      ((hclose (c g) (by omega) (by omega)).mono le_rfl (max_le ?_ ?_))
    · rintro ⟨h', hh', h1, h2⟩
      rw [hc g hg h' hh' h1] at h2
      exact h2.false
    · refine le_trans ?_ hkn
      exact (Finset.le_sup (f := fun m ↦ r m h) (Finset.mem_range.mpr hlt)).trans
        (le_sup_right.trans le_sup_left)
    · exact (le_sup_right.trans le_sup_left).trans hln
  · have hmem : h ∈ F g := by
      cases hch : c h with
      | zero => exact .inl ⟨hh, hch⟩
      | succ m =>
        refine .inr (mem_biUnion (show m < c g by omega) ⟨⟨⟨hh, hch⟩, ?_, ?_⟩, ?_⟩)
        · rw [← ha m (by omega), ← hb (m + 1) (by omega)]
          exact (hL.2.2 m (by omega)).1
        · rw [← ha (m + 2) (by omega), ← hb (m + 1) (by omega)]
          exact (hL.2.2 (m + 1) (by omega)).2
        · by_contra hge
          refine hN m g h (by rw [hμν hh hch]; exact not_lt.mp hge)
            ((hclose (m + 1) (by omega) (by omega)).mono le_rfl ?_)
          have : κ (c h - 1) h ≤ k h := le_sup_right
          rw [hch, Nat.add_sub_cancel] at this
          exact this.trans hkn
    refine hd h g h0 ((hclose 1 (by omega) (by omega)).mono le_rfl ?_)
    exact (Finset.le_sup (f := fun h ↦ d h g) ((hF g).mem_toFinset.mpr hmem)).trans
      (le_sup_right.trans hln)

end TopologyByExample.OpenProblems.Resolved.Interleaved
