/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.SetTheoreticFlagship

/-!
# Michael's Lindelöf product problem under CH (TBE-OP-0006)

Formalizes the classic Continuum Hypothesis construction of a regular `T₁` Lindelöf space `X`
whose product with the irrationals `ℕ → ℕ` is not Lindelöf, due to E. Michael (*Paracompactness
and the Lindelöf property in finite and countable Cartesian products*, Compositio Math. 23 (1971),
199–214; building on his 1963 Michael line).

Working inside Cantor space `C = ℕ → Bool`, let `Q` be the countable dense set of eventually-false
sequences and let `encode : (ℕ → ℕ) → C` send a sequence of run-lengths of `false` to the
corresponding sequence with infinitely many `true` entries. Every open set `U ⊆ C` containing `Q`
pulls back along `encode` to a dense open subset of `ℕ → ℕ`. Under CH (`𝔠 = ℵ₁`), there are at
most `ℵ₁` open subsets of `C` containing `Q`; a transfinite recursion of length `ω₁` using the
Baire property of `ℕ → ℕ` selects distinct points `f α : ℕ → ℕ` such that `encode (f α)` lies in
all earlier open supersets of `Q`. Equipping `Q ⊕ ω₁` with the Michael-type topology (isolating
each point of `ω₁` and keeping `C`-neighbourhoods at `Q`) gives a zero-dimensional (hence regular
`T₁`) Lindelöf space `X`, while `{(inr α, f α) | α < ω₁}` is an uncountable closed discrete subset
of `X × (ℕ → ℕ)`.

Combined with the library's certified consistency of CH (`Forcing.chIndependentOfZFC`), this gives
a consistent positive resolution (`side: consistent`) of `TBE-OP-0006`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0006

open TopologyByExample.OpenProblems.SetTheoreticFlagship

private abbrev Cantor := ℕ → Bool
private abbrev Baire := ℕ → ℕ

/-- The countable dense subset of `ℕ → Bool` consisting of eventually-`false` sequences. -/
private def QSet : Set Cantor :=
  {x : Cantor | ∃ N : ℕ, ∀ n ≥ N, x n = false}

private theorem countable_QSet : QSet.Countable := by
  have hsub : QSet ⊆ ⋃ N : ℕ, {x : Cantor | ∀ n ≥ N, x n = false} := by
    intro x ⟨N, hN⟩
    exact mem_iUnion.mpr ⟨N, hN⟩
  refine (countable_iUnion fun N => ?_).mono hsub
  have hinj : Function.Injective (fun x : {x : Cantor // ∀ n ≥ N, x n = false} =>
      fun i : Fin N => x.val i.val) := by
    rintro ⟨x, hx⟩ ⟨y, hy⟩ hxy
    apply Subtype.ext
    funext n
    by_cases hn : n < N
    · exact congrFun hxy ⟨n, hn⟩
    · have hge : n ≥ N := le_of_not_gt hn
      exact (hx n hge).trans (hy n hge).symm
  have : Countable {x : Cantor // ∀ n ≥ N, x n = false} := hinj.countable
  exact Set.to_countable _

/-- Cumulative positions of the `true` entries coded by run lengths `f : ℕ → ℕ`. -/
private def truePos (f : Baire) : ℕ → ℕ
  | 0 => f 0
  | k + 1 => truePos f k + f (k + 1) + 1

private theorem truePos_strictMono (f : Baire) : StrictMono (truePos f) :=
  strictMono_nat_of_lt_succ fun k => by simp [truePos]

private theorem le_truePos (f : Baire) (k : ℕ) : k ≤ truePos f k := by
  induction k with
  | zero => exact Nat.zero_le _
  | succ k ih =>
    simp only [truePos]
    omega

private theorem truePos_congr {f g : Baire} {k : ℕ} (h : ∀ j ≤ k, f j = g j) :
    truePos f k = truePos g k := by
  induction k with
  | zero => exact h 0 le_rfl
  | succ k ih =>
    simp only [truePos, ih fun j hj => h j (Nat.le_succ_of_le hj), h (k + 1) le_rfl]

/-- Continuous injection from Baire space `ℕ → ℕ` into `Cantor \ QSet`. -/
private def encode (f : Baire) : Cantor :=
  fun n => decide (∃ k ≤ n, truePos f k = n)

private theorem encode_truePos (f : Baire) (k : ℕ) : encode f (truePos f k) = true := by
  simp only [encode, decide_eq_true_eq]
  exact ⟨k, le_truePos f k, rfl⟩

private theorem encode_eq_true_iff (f : Baire) (n : ℕ) :
    encode f n = true ↔ ∃ k, truePos f k = n := by
  simp only [encode, decide_eq_true_eq]
  exact ⟨fun ⟨k, _, hk⟩ => ⟨k, hk⟩, fun ⟨k, hk⟩ => ⟨k, hk ▸ le_truePos f k, hk⟩⟩

private theorem encode_not_mem_QSet (f : Baire) : encode f ∉ QSet := by
  rintro ⟨N, hN⟩
  have h1 : encode f (truePos f N) = true := encode_truePos f N
  have h2 : encode f (truePos f N) = false := hN (truePos f N) (le_truePos f N)
  rw [h1] at h2
  exact Bool.noConfusion h2

private theorem encode_congr {f g : Baire} {n : ℕ} (h : ∀ j ≤ n, f j = g j) :
    encode f n = encode g n := by
  simp only [encode]
  congr 1
  refine propext ⟨?_, ?_⟩
  · rintro ⟨k, hk, heq⟩
    exact ⟨k, hk, (truePos_congr fun j hj => h j (hj.trans hk)).symm.trans heq⟩
  · rintro ⟨k, hk, heq⟩
    exact ⟨k, hk, (truePos_congr fun j hj => h j (hj.trans hk)).trans heq⟩

private theorem continuous_encode : Continuous encode := by
  refine continuous_pi fun n => ?_
  have hfactor : (fun f : Baire => encode f n) =
      (fun v : Fin (n + 1) → ℕ =>
        encode (fun j => if hj : j < n + 1 then v ⟨j, hj⟩ else 0) n) ∘
      (fun f : Baire => fun i : Fin (n + 1) => f i.val) := by
    funext f
    simp only [Function.comp_apply]
    apply encode_congr
    intro j hj
    have hlt : j < n + 1 := Nat.lt_succ_of_le hj
    simp [hlt]
  rw [hfactor]
  exact continuous_of_discreteTopology.comp (continuous_pi fun i => continuous_apply i.val)

private theorem truePos_eq_of_encode_eq {f g : Baire} (h : encode f = encode g) :
    ∀ k, truePos f k = truePos g k := by
  intro k
  induction k using Nat.strong_induction_on with
  | ind k ih =>
    have h1 : ∃ j, truePos g j = truePos f k :=
      (encode_eq_true_iff g _).mp (congrFun h.symm (truePos f k) ▸ encode_truePos f k)
    have h2 : ∃ j, truePos f j = truePos g k :=
      (encode_eq_true_iff f _).mp (congrFun h (truePos g k) ▸ encode_truePos g k)
    obtain ⟨j1, hj1⟩ := h1
    obtain ⟨j2, hj2⟩ := h2
    have hle1 : k ≤ j1 := by
      by_contra hlt
      have hlt' : j1 < k := Nat.lt_of_not_ge hlt
      have heq : truePos f j1 = truePos f k := (ih j1 hlt').trans hj1
      exact hlt'.ne ((truePos_strictMono f).injective heq)
    have hle2 : k ≤ j2 := by
      by_contra hlt
      have hlt' : j2 < k := Nat.lt_of_not_ge hlt
      have heq : truePos g j2 = truePos g k := (ih j2 hlt').symm.trans hj2
      exact hlt'.ne ((truePos_strictMono g).injective heq)
    have hle_fg : truePos g k ≤ truePos f k := hj1 ▸ (truePos_strictMono g).monotone hle1
    have hle_gf : truePos f k ≤ truePos g k := hj2 ▸ (truePos_strictMono f).monotone hle2
    exact le_antisymm hle_gf hle_fg

private theorem injective_encode : Function.Injective encode := by
  intro f g h
  have hpos := truePos_eq_of_encode_eq h
  funext k
  cases k with
  | zero => exact hpos 0
  | succ k =>
    have h1 := hpos (k + 1)
    have h0 := hpos k
    simp only [truePos] at h1
    omega

/-- Cylinder neighbourhood of `f` on the first `m` coordinates. -/
private def cyl (m : ℕ) (f : Baire) : Set Baire :=
  {g : Baire | ∀ i < m, g i = f i}

private theorem mem_cyl (m : ℕ) (f : Baire) : f ∈ cyl m f := fun _ _ => rfl

private theorem isOpen_cyl (m : ℕ) (f : Baire) : IsOpen (cyl m f) := by
  have heq : cyl m f = ⋂ i : Fin m, (fun g : Baire => g i.val) ⁻¹' {f i.val} := by
    ext g
    simp [cyl, Fin.forall_iff]
  rw [heq]
  exact isOpen_iInter_of_finite fun i =>
    (isOpen_discrete ({f i.val} : Set ℕ)).preimage (continuous_apply i.val)

private theorem exists_cyl_subset {W : Set Baire} {f : Baire} (hW : IsOpen W) (hf : f ∈ W) :
    ∃ m : ℕ, cyl m f ⊆ W := by
  rw [isOpen_pi_iff] at hW
  obtain ⟨I, u, hu, hsub⟩ := hW f hf
  refine ⟨I.sup id + 1, fun g hg => hsub ?_⟩
  intro i hi
  have hlt : i < I.sup id + 1 := Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
  rw [hg i hlt]
  exact (hu i hi).2

/-- Every open superset of `QSet` in `Cantor` pulls back to a dense open set in `Baire`. -/
private theorem dense_preimage_encode {U : Set Cantor} (hU : IsOpen U) (hQ : QSet ⊆ U) :
    Dense (encode ⁻¹' U) := by
  rw [dense_iff_inter_open]
  intro W hW ⟨f₀, hf₀⟩
  obtain ⟨m, hm⟩ := exists_cyl_subset hW hf₀
  let c₀ : Cantor := fun n => decide (∃ k < m, truePos f₀ k = n)
  have hc₀Q : c₀ ∈ QSet := by
    refine ⟨(Finset.range m).sup (truePos f₀) + 1, fun n hn => ?_⟩
    simp only [c₀, decide_eq_false_iff_not]
    rintro ⟨k, hk, rfl⟩
    have hle : truePos f₀ k ≤ (Finset.range m).sup (truePos f₀) :=
      Finset.le_sup (Finset.mem_range.mpr hk)
    omega
  have hc₀U : c₀ ∈ U := hQ hc₀Q
  rw [isOpen_pi_iff] at hU
  obtain ⟨I, u, hu, hsubU⟩ := hU c₀ hc₀U
  let N : ℕ := I.sup id + 1
  let f : Baire := fun k => if k < m then f₀ k else N
  have hfW : f ∈ W := hm fun i hi => by simp [f, hi]
  have hfU : encode f ∈ U := by
    refine hsubU fun n hn => ?_
    have hnN : n < N := Nat.lt_succ_of_le (Finset.le_sup (f := id) hn)
    have hagree : encode f n = c₀ n := by
      apply Bool.eq_iff_iff.mpr
      rw [encode_eq_true_iff]
      simp only [c₀, decide_eq_true_eq]
      constructor
      · rintro ⟨k, hk⟩
        by_cases hkm : k < m
        · refine ⟨k, hkm, ?_⟩
          rw [← hk]
          exact truePos_congr fun j hj => by simp [f, lt_of_le_of_lt hj hkm]
        · exfalso
          have hmk : m ≤ k := le_of_not_gt hkm
          have hge : N ≤ truePos f m := by
            cases m with
            | zero => simp [truePos, f]
            | succ m' =>
              simp only [truePos, f, lt_self_iff_false, ↓reduceIte]
              omega
          have hle : truePos f m ≤ truePos f k := (truePos_strictMono f).monotone hmk
          omega
      · rintro ⟨k, hkm, hk⟩
        refine ⟨k, ?_⟩
        rw [← hk]
        exact truePos_congr fun j hj => by simp [f, lt_of_le_of_lt hj hkm]
    rw [hagree]
    exact (hu n hn).2
  exact ⟨f, hfW, hfU⟩

/-- Direct Baire category theorem for `ℕ → ℕ`: any countable intersection of dense open sets
is nonempty. -/
private theorem baire_iInter_nonempty (W : ℕ → Set Baire)
    (hopen : ∀ n, IsOpen (W n)) (hdense : ∀ n, Dense (W n)) :
    (⋂ n, W n).Nonempty := by
  have step : ∀ n (m : ℕ) (f : Baire),
      ∃ p : ℕ × Baire, m < p.1 ∧ p.2 ∈ cyl m f ∧ cyl p.1 p.2 ⊆ W n := by
    intro n m f
    obtain ⟨g, hgC, hgW⟩ := dense_iff_inter_open.mp (hdense n) (cyl m f) (isOpen_cyl m f)
      ⟨f, mem_cyl m f⟩
    obtain ⟨k, hk⟩ := exists_cyl_subset (hopen n) hgW
    refine ⟨(max (m + 1) k, g), by omega, hgC, fun h hh => hk fun i hi => hh i (by omega)⟩
  let seq : ℕ → ℕ × Baire := Nat.rec (0, fun _ => 0) fun n prev =>
    (step n prev.1 prev.2).choose
  have hstep : ∀ n, (seq n).1 < (seq (n + 1)).1 ∧
      (seq (n + 1)).2 ∈ cyl (seq n).1 (seq n).2 ∧
      cyl (seq (n + 1)).1 (seq (n + 1)).2 ⊆ W n := fun n =>
    (step n (seq n).1 (seq n).2).choose_spec
  have hmono : StrictMono (fun n => (seq n).1) := strictMono_nat_of_lt_succ fun n => (hstep n).1
  have hge_id : ∀ n, n ≤ (seq n).1 := fun n => by
    induction n with
    | zero => exact Nat.zero_le _
    | succ n ih => have := (hstep n).1; omega
  have hcompat : ∀ a b, a ≤ b → ∀ i < (seq a).1, (seq b).2 i = (seq a).2 i := by
    intro a b hab
    induction b with
    | zero =>
      have ha : a = 0 := Nat.eq_zero_of_le_zero hab
      subst ha
      intro _ _; rfl
    | succ b ih =>
      rcases Nat.eq_or_lt_of_le hab with rfl | hlt
      · intro _ _; rfl
      · intro i hi
        have hab' : a ≤ b := Nat.le_of_lt_succ hlt
        have hlt_b : i < (seq b).1 := lt_of_lt_of_le hi (hmono.monotone hab')
        exact ((hstep b).2.1 i hlt_b).trans (ih hab' i hi)
  let f : Baire := fun i => (seq (i + 1)).2 i
  refine ⟨f, mem_iInter.mpr fun n => (hstep n).2.2 fun i hi => ?_⟩
  by_cases hle : i + 1 ≤ n + 1
  · have hlt_i : i < (seq (i + 1)).1 := lt_of_lt_of_le (Nat.lt_succ_self i) (hge_id (i + 1))
    exact (hcompat (i + 1) (n + 1) hle i hlt_i).symm
  · exact hcompat (n + 1) (i + 1) (le_of_not_ge hle) i hi

/-- The complement of a singleton in `ℕ → ℕ` is dense open. -/
private theorem dense_compl_singleton (g : Baire) : Dense ({g}ᶜ : Set Baire) := by
  rw [dense_iff_inter_open]
  intro W hW ⟨f, hf⟩
  obtain ⟨m, hm⟩ := exists_cyl_subset hW hf
  let h : Baire := fun i => if i < m then f i else g i + 1
  refine ⟨h, hm fun i hi => by simp [h, hi], ?_⟩
  intro heq
  have := congrFun heq m
  simp [h] at this

/-- Any countable family of open supersets of `QSet` and any countable set of forbidden Baire
points leaves a point of `ℕ → ℕ` whose `encode`-image lies in all of them. -/
private theorem exists_baire_avoiding {ι : Type} [Countable ι]
    (U : ι → Set Cantor) (hUopen : ∀ i, IsOpen (U i)) (hUQ : ∀ i, QSet ⊆ U i)
    (F : Set Baire) (hF : F.Countable) :
    ∃ f : Baire, f ∉ F ∧ ∀ i, encode f ∈ U i := by
  have : Countable F := hF.to_subtype
  let J := Option (ι ⊕ F)
  have : Countable J := inferInstance
  let W : J → Set Baire := fun j => match j with
    | none => univ
    | some (Sum.inl i) => encode ⁻¹' U i
    | some (Sum.inr x) => {x.val}ᶜ
  have hWopen : ∀ j, IsOpen (W j) := by
    rintro (_ | i | x)
    · exact isOpen_univ
    · exact (hUopen i).preimage continuous_encode
    · exact isClosed_singleton.isOpen_compl
  have hWdense : ∀ j, Dense (W j) := by
    rintro (_ | i | x)
    · exact dense_univ
    · exact dense_preimage_encode (hUopen i) (hUQ i)
    · exact dense_compl_singleton x.val
  obtain ⟨e, he⟩ := exists_surjective_nat J
  obtain ⟨f, hf⟩ := baire_iInter_nonempty (fun n => W (e n))
    (fun n => hWopen (e n)) (fun n => hWdense (e n))
  refine ⟨f, ?_, ?_⟩
  · intro hfF
    obtain ⟨n, hn⟩ := he (some (Sum.inr ⟨f, hfF⟩))
    have hmem : f ∈ W (e n) := mem_iInter.mp hf n
    rw [hn] at hmem
    exact hmem rfl
  · intro i
    obtain ⟨n, hn⟩ := he (some (Sum.inl i))
    have hmem : f ∈ W (e n) := mem_iInter.mp hf n
    rw [hn] at hmem
    exact hmem

/-- Open subsets of `Cantor` have cardinality at most `𝔠`. -/
private theorem mk_opens_cantor_le_continuum :
    #{U : Set Cantor // IsOpen U} ≤ Cardinal.continuum.{0} := by
  obtain ⟨B, hBcount, _, hBbasis⟩ := exists_countable_basis Cantor
  have : Countable B := hBcount.to_subtype
  have hinj : Function.Injective (fun U : {U : Set Cantor // IsOpen U} =>
      {b : B | b.val ⊆ U.val}) := by
    rintro ⟨U₁, hU₁⟩ ⟨U₂, hU₂⟩ heq
    dsimp only at heq
    apply Subtype.ext
    ext x
    constructor <;> intro hx
    · obtain ⟨b, hbB, hxb, hbU⟩ := hBbasis.exists_subset_of_mem_open hx hU₁
      have hmem : (⟨b, hbB⟩ : B) ∈ {b : B | b.val ⊆ U₂} := by
        rw [← heq]
        exact hbU
      exact hmem hxb
    · obtain ⟨b, hbB, hxb, hbU⟩ := hBbasis.exists_subset_of_mem_open hx hU₂
      have hmem : (⟨b, hbB⟩ : B) ∈ {b : B | b.val ⊆ U₁} := by
        rw [heq]
        exact hbU
      exact hmem hxb
  calc #{U : Set Cantor // IsOpen U}
      ≤ #(Set B) := Cardinal.mk_le_of_injective hinj
    _ = 2 ^ #B := Cardinal.mk_set
    _ ≤ 2 ^ ℵ₀ := Cardinal.power_le_power_left (by norm_num) (Cardinal.mk_le_aleph0)
    _ = Cardinal.continuum.{0} := Cardinal.two_power_aleph0

/-- Well-ordered index type of order type `ω₁` in `Type 0`. -/
private abbrev Omega1 : Type := (Cardinal.aleph.{0} 1).ord.ToType

private theorem mk_Omega1 : #Omega1 = ℵ₁ := by
  rw [Cardinal.mk_toType, Cardinal.card_ord]

private theorem not_countable_Omega1 : ¬ Countable Omega1 := by
  intro hc
  have hle : #Omega1 ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [mk_Omega1] at hle
  exact (Cardinal.aleph0_lt_aleph_one).not_ge hle

private theorem countable_Iio_Omega1 (α : Omega1) : (Set.Iio α).Countable := by
  rw [← Cardinal.le_aleph0_iff_set_countable]
  let o : Ordinal.{0} := (Ordinal.ToType.mk.symm α).val
  have ho : o < (Cardinal.aleph.{0} 1).ord := (Ordinal.ToType.mk.symm α).property
  have hcard : #(Set.Iio α) = o.card := by
    have heq : #(Set.Iio α) = #o.ToType := by
      refine Cardinal.mk_congr
        ⟨fun x => Ordinal.ToType.mk ⟨(Ordinal.ToType.mk.symm x.val).val,
            Ordinal.ToType.mk.symm.strictMono x.property⟩,
          fun y => ⟨Ordinal.ToType.mk ⟨(Ordinal.ToType.mk.symm y).val,
            (Ordinal.ToType.mk.symm y).property.trans ho⟩, ?_⟩, ?_, ?_⟩
      · change Ordinal.ToType.mk ⟨(Ordinal.ToType.mk.symm y).val, _⟩ < α
        rw [← Ordinal.ToType.mk.symm.strictMono.lt_iff_lt, OrderIso.symm_apply_apply]
        exact (Ordinal.ToType.mk.symm y).property
      · intro x
        ext
        simp
      · intro y
        apply Ordinal.ToType.mk.symm.injective
        ext
        simp
    rw [heq, Cardinal.mk_toType]
  rw [hcard]
  exact Cardinal.lt_aleph_one_iff.mp (Cardinal.lt_ord.mp ho)

/-- Under CH, there is a family `f : Omega1 → Baire` of distinct Baire points whose `encode`-images
are `ω₁`-concentrated around `QSet`: every open `U ⊆ Cantor` containing `QSet` contains
`encode (f α)` for all sufficiently large `α : Omega1`. -/
private theorem exists_concentrated_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ∃ f : Omega1 → Baire, Function.Injective f ∧
      ∀ U : Set Cantor, IsOpen U → QSet ⊆ U →
        ∃ α₀ : Omega1, ∀ α : Omega1, α₀ ≤ α → encode (f α) ∈ U := by
  let OpenQ := {U : Set Cantor // IsOpen U ∧ QSet ⊆ U}
  have hOpenQ_ne : Nonempty OpenQ := ⟨⟨univ, isOpen_univ, subset_univ _⟩⟩
  have hOpenQ_le : #OpenQ ≤ #Omega1 := by
    have h1 : #OpenQ ≤ #{U : Set Cantor // IsOpen U} :=
      Cardinal.mk_le_of_injective (f := fun U : OpenQ => (⟨U.val, U.property.1⟩ : {U // IsOpen U}))
        (fun U₁ U₂ h => Subtype.ext (by simpa using h))
    exact h1.trans (mk_opens_cantor_le_continuum.trans (by rw [hCH, mk_Omega1]))
  obtain ⟨ιinj⟩ : Nonempty (OpenQ ↪ Omega1) := by rwa [← Cardinal.le_def]
  let enumU : Omega1 → OpenQ := Function.invFun ιinj
  have henumU : Function.Surjective enumU :=
    Function.LeftInverse.surjective (Function.leftInverse_invFun ιinj.injective)
  let step : ∀ α : Omega1, (∀ β : Omega1, β < α → Baire) → Baire := fun α prev => by
    have hIio : (Set.Iio α).Countable := countable_Iio_Omega1 α
    have hIic : (Set.Iic α).Countable := by
      have : Set.Iic α = insert α (Set.Iio α) := by
        ext β; simp [le_iff_eq_or_lt, eq_comm]
      rw [this]
      exact hIio.insert α
    have : Countable (Set.Iic α) := hIic.to_subtype
    let F : Set Baire := range (fun β : Set.Iio α => prev β.val β.property)
    have hF : F.Countable := by
      have : Countable (Set.Iio α) := hIio.to_subtype
      exact countable_range _
    exact (exists_baire_avoiding (fun β : Set.Iic α => (enumU β.val).val)
      (fun β => (enumU β.val).property.1) (fun β => (enumU β.val).property.2) F hF).choose
  let f : Omega1 → Baire := (wellFounded_lt (α := Omega1)).fix step
  have hf_spec : ∀ α : Omega1,
      (∀ β : Omega1, β < α → f α ≠ f β) ∧
      (∀ β : Omega1, β ≤ α → encode (f α) ∈ (enumU β).val) := by
    intro α
    have hfix : f α = step α (fun β _ => f β) :=
      WellFounded.fix_eq (wellFounded_lt (α := Omega1)) step α
    rw [hfix]
    have hIio : (Set.Iio α).Countable := countable_Iio_Omega1 α
    have hIic : (Set.Iic α).Countable := by
      have : Set.Iic α = insert α (Set.Iio α) := by
        ext β; simp [le_iff_eq_or_lt, eq_comm]
      rw [this]
      exact hIio.insert α
    have : Countable (Set.Iic α) := hIic.to_subtype
    have : Countable (Set.Iio α) := hIio.to_subtype
    have hchoose := (exists_baire_avoiding (fun β : Set.Iic α => (enumU β.val).val)
      (fun β => (enumU β.val).property.1) (fun β => (enumU β.val).property.2)
      (range (fun β : Set.Iio α => f β.val)) (countable_range _)).choose_spec
    constructor
    · intro β hβα heq
      exact hchoose.1 ⟨⟨β, hβα⟩, heq.symm⟩
    · intro β hβα
      exact hchoose.2 ⟨β, hβα⟩
  refine ⟨f, ?_, ?_⟩
  · intro α β hab
    rcases lt_trichotomy α β with hlt | rfl | hgt
    · exact absurd hab.symm ((hf_spec β).1 α hlt)
    · rfl
    · exact absurd hab ((hf_spec α).1 β hgt)
  · intro U hU hQ
    obtain ⟨α₀, hα₀⟩ := henumU ⟨U, hU, hQ⟩
    refine ⟨α₀, fun α hle => ?_⟩
    have := (hf_spec α).2 α₀ hle
    rwa [hα₀] at this

/-- The underlying type of the Michael-Cantor space: `QSet ⊕ Omega1`. -/
private abbrev MichaelSpace := QSet ⊕ Omega1

/-- Map embedding `MichaelSpace` into `Cantor`, parameterized by `f : Omega1 → Baire`. -/
private def toCantor (f : Omega1 → Baire) : MichaelSpace → Cantor
  | Sum.inl q => q.val
  | Sum.inr α => encode (f α)

private theorem injective_toCantor {f : Omega1 → Baire} (hf : Function.Injective f) :
    Function.Injective (toCantor f) := by
  rintro (q₁ | α₁) (q₂ | α₂) h
  · exact congrArg Sum.inl (Subtype.ext h)
  · change q₁.val = encode (f α₂) at h
    exact absurd (h ▸ q₁.property) (encode_not_mem_QSet (f α₂))
  · change encode (f α₁) = q₂.val at h
    exact absurd (h.symm ▸ q₂.property) (encode_not_mem_QSet (f α₁))
  · exact congrArg Sum.inr (hf (injective_encode h))

/-- Michael-type topology on `QSet ⊕ Omega1`: points of `Omega1` are isolated, while points of
`QSet` inherit open neighbourhoods from `Cantor`. -/
private abbrev michaelTopology (f : Omega1 → Baire) : TopologicalSpace MichaelSpace where
  IsOpen S := ∀ q : QSet, Sum.inl q ∈ S →
    ∃ U : Set Cantor, IsOpen U ∧ q.val ∈ U ∧ toCantor f ⁻¹' U ⊆ S
  isOpen_univ := fun _ _ => ⟨univ, isOpen_univ, trivial, subset_univ _⟩
  isOpen_inter S T hS hT := fun q ⟨hqS, hqT⟩ => by
    obtain ⟨U₁, hU₁, hq₁, hsub₁⟩ := hS q hqS
    obtain ⟨U₂, hU₂, hq₂, hsub₂⟩ := hT q hqT
    exact ⟨U₁ ∩ U₂, hU₁.inter hU₂, ⟨hq₁, hq₂⟩, fun x hx => ⟨hsub₁ hx.1, hsub₂ hx.2⟩⟩
  isOpen_sUnion ℱ hℱ := fun q ⟨S, hSℱ, hqS⟩ => by
    obtain ⟨U, hU, hqU, hsub⟩ := hℱ S hSℱ q hqS
    exact ⟨U, hU, hqU, hsub.trans (subset_sUnion_of_mem hSℱ)⟩

private theorem continuous_toCantor (f : Omega1 → Baire) :
    @Continuous MichaelSpace Cantor (michaelTopology f) _ (toCantor f) := by
  let _ := michaelTopology f
  refine continuous_def.mpr fun U hU => ?_
  intro q hq
  exact ⟨U, hU, hq, Subset.rfl⟩

private theorem isOpen_singleton_inr (f : Omega1 → Baire) (α : Omega1) :
    @IsOpen MichaelSpace (michaelTopology f) {Sum.inr α} := by
  intro q hq
  cases (show Sum.inl q = Sum.inr α from hq)

private theorem isClosed_singleton_inr (f : Omega1 → Baire) (α : Omega1) :
    @IsClosed MichaelSpace (michaelTopology f) {Sum.inr α} := by
  let _ := michaelTopology f
  rw [← isOpen_compl_iff]
  intro q _
  refine ⟨{encode (f α)}ᶜ, isClosed_singleton.isOpen_compl, ?_, ?_⟩
  · intro heq
    exact encode_not_mem_QSet (f α) (heq ▸ q.property)
  · intro x hx heqx
    subst heqx
    exact hx rfl

private theorem t1Space_michael {f : Omega1 → Baire} (hf : Function.Injective f) :
    @T1Space MichaelSpace (michaelTopology f) := by
  let _ := michaelTopology f
  refine ⟨fun x => ?_⟩
  rcases x with q | α
  · have heq : ({Sum.inl q} : Set MichaelSpace) = toCantor f ⁻¹' {q.val} := by
      ext y
      simp only [mem_singleton_iff, mem_preimage]
      exact ⟨fun h => h ▸ rfl, fun h => injective_toCantor hf h⟩
    rw [heq]
    exact isClosed_singleton.preimage (continuous_toCantor f)
  · exact isClosed_singleton_inr f α

private theorem regularSpace_michael (f : Omega1 → Baire) :
    @RegularSpace MichaelSpace (michaelTopology f) := by
  let _ := michaelTopology f
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x s hs => ?_
  obtain ⟨S, hSsub, hSopen, hxS⟩ := mem_nhds_iff.mp hs
  rcases x with q | α
  · obtain ⟨U, hUopen, hqU, hsub⟩ := hSopen q hxS
    obtain ⟨K, ⟨hKnhds, hKclosed⟩, hKU⟩ :=
      (closed_nhds_basis q.val).mem_iff.mp (hUopen.mem_nhds hqU)
    refine ⟨toCantor f ⁻¹' K, (continuous_toCantor f).continuousAt.preimage_mem_nhds hKnhds,
      hKclosed.preimage (continuous_toCantor f), ((preimage_mono hKU).trans hsub).trans hSsub⟩
  · refine ⟨{Sum.inr α}, (isOpen_singleton_inr f α).mem_nhds rfl,
      isClosed_singleton_inr f α, (singleton_subset_iff.mpr hxS).trans hSsub⟩

private theorem lindelofSpace_michael {f : Omega1 → Baire}
    (hconc : ∀ U : Set Cantor, IsOpen U → QSet ⊆ U →
      ∃ α₀ : Omega1, ∀ α : Omega1, α₀ ≤ α → encode (f α) ∈ U) :
    @LindelofSpace MichaelSpace (michaelTopology f) := by
  let _ := michaelTopology f
  refine ⟨isLindelof_iff_countable_subcover.mpr fun {ι} V hVopen hVcov => ?_⟩
  have hQpick : ∀ q : QSet, ∃ i : ι, ∃ U : Set Cantor,
      IsOpen U ∧ q.val ∈ U ∧ toCantor f ⁻¹' U ⊆ V i := fun q => by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hVcov (mem_univ (Sum.inl q)))
    obtain ⟨U, hUopen, hqU, hsub⟩ := hVopen i q hi
    exact ⟨i, U, hUopen, hqU, hsub⟩
  choose iQ UQ hUQopen hqUQ hUQsub using hQpick
  let U : Set Cantor := ⋃ q : QSet, UQ q
  have hUopen : IsOpen U := isOpen_iUnion hUQopen
  have hQU : QSet ⊆ U := fun c hc => mem_iUnion.mpr ⟨⟨c, hc⟩, hqUQ ⟨c, hc⟩⟩
  obtain ⟨α₀, hα₀⟩ := hconc U hUopen hQU
  have hApick : ∀ α : Omega1, ∃ i : ι, Sum.inr α ∈ V i := fun α =>
    mem_iUnion.mp (hVcov (mem_univ (Sum.inr α)))
  choose iA hiA using hApick
  let t : Set ι := range iQ ∪ iA '' Set.Iio α₀
  have ht : t.Countable := by
    have : Countable QSet := countable_QSet.to_subtype
    exact (countable_range iQ).union ((countable_Iio_Omega1 α₀).image iA)
  refine ⟨t, ht, fun x _ => ?_⟩
  rcases x with q | α
  · refine mem_biUnion (Or.inl ⟨q, rfl⟩) ?_
    exact hUQsub q (hqUQ q)
  · by_cases hle : α₀ ≤ α
    · obtain ⟨q, hq⟩ := mem_iUnion.mp (hα₀ α hle)
      exact mem_biUnion (Or.inl ⟨q, rfl⟩) (hUQsub q hq)
    · exact mem_biUnion (Or.inr ⟨α, lt_of_not_ge hle, rfl⟩) (hiA α)

private theorem not_lindelof_prod_baire (f : Omega1 → Baire) :
    ¬ @LindelofSpace (MichaelSpace × Baire)
        (@instTopologicalSpaceProd _ _ (michaelTopology f) _) := by
  let _ : TopologicalSpace MichaelSpace := michaelTopology f
  let Δ : Set (MichaelSpace × Baire) := range (fun α : Omega1 => (Sum.inr α, f α))
  have hΔclosed : IsClosed Δ := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    rintro ⟨x, y⟩ hxy
    rcases x with q | α
    · have hne : q.val ≠ encode y := fun heq => encode_not_mem_QSet y (heq ▸ q.property)
      obtain ⟨U, V, hU, hV, hqU, hyV, hdisj⟩ := t2_separation hne
      refine ⟨(toCantor f ⁻¹' U) ×ˢ (encode ⁻¹' V), ?_,
        (hU.preimage (continuous_toCantor f)).prod (hV.preimage continuous_encode),
        ⟨hqU, hyV⟩⟩
      rintro ⟨x', y'⟩ ⟨h1, h2⟩ ⟨α, heq⟩
      have h1' : encode (f α) ∈ U := by
        have := congrArg Prod.fst heq
        dsimp at this
        simpa [toCantor, ← this] using h1
      have h2' : encode (f α) ∈ V := by
        have := congrArg Prod.snd heq
        dsimp at this
        simpa [← this] using h2
      exact disjoint_left.mp hdisj h1' h2'
    · have hne : y ≠ f α := fun heq => hxy ⟨α, Prod.ext rfl heq.symm⟩
      refine ⟨({Sum.inr α} : Set MichaelSpace) ×ˢ ({f α}ᶜ : Set Baire), ?_,
        (isOpen_singleton_inr f α).prod isClosed_singleton.isOpen_compl, ⟨rfl, hne⟩⟩
      rintro ⟨x', y'⟩ ⟨hx', hy'⟩ ⟨β, heq⟩
      have hx'' : Sum.inr β = Sum.inr α := (congrArg Prod.fst heq).trans hx'
      have hβα : β = α := Sum.inr.inj hx''
      subst hβα
      exact hy' (congrArg Prod.snd heq).symm
  intro hL
  let V : Option Omega1 → Set (MichaelSpace × Baire)
    | none => Δᶜ
    | some α => ({Sum.inr α} : Set MichaelSpace) ×ˢ (univ : Set Baire)
  have hVopen : ∀ i, IsOpen (V i) := by
    rintro (_ | α)
    · exact hΔclosed.isOpen_compl
    · exact (isOpen_singleton_inr f α).prod isOpen_univ
  have hVcov : (univ : Set (MichaelSpace × Baire)) ⊆ ⋃ i, V i := by
    rintro ⟨x, y⟩ _
    by_cases hmem : (x, y) ∈ Δ
    · obtain ⟨α, hα⟩ := hmem
      refine mem_iUnion.mpr ⟨some α, ?_⟩
      exact ⟨(congrArg Prod.fst hα).symm, trivial⟩
    · exact mem_iUnion.mpr ⟨none, hmem⟩
  obtain ⟨t, htcount, htcov⟩ :=
    isLindelof_iff_countable_subcover.mp hL.isLindelof_univ V hVopen hVcov
  have hall : ∀ α : Omega1, some α ∈ t := by
    intro α
    obtain ⟨i, hit, hi⟩ := mem_iUnion₂.mp (htcov (mem_univ (Sum.inr α, f α)))
    rcases i with _ | β
    · exact absurd ⟨α, rfl⟩ hi
    · have hβα : α = β := Sum.inr.inj hi.1
      rwa [hβα]
  have hinj : Function.Injective (fun α : Omega1 => (⟨some α, hall α⟩ : t)) :=
    fun _ _ h => Option.some.inj (congrArg Subtype.val h)
  have : Countable t := htcount.to_subtype
  exact not_countable_Omega1 hinj.countable

/-- Under CH (`𝔠 = ℵ₁`), there exists a regular `T₁` Lindelöf space whose product with the
irrationals `ℕ → ℕ` is not Lindelöf (Michael 1971). -/
theorem michael_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    MichaelLindelofProductProblem := by
  obtain ⟨f, hfinj, hconc⟩ := exists_concentrated_of_ch hCH
  exact ⟨MichaelSpace, michaelTopology f, regularSpace_michael f, t1Space_michael hfinj,
    lindelofSpace_michael hconc, not_lindelof_prod_baire f⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0006
