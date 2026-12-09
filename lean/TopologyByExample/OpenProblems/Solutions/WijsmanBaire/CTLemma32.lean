/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WijsmanBaire.CTDefs
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# The Fleissner–Kunen lemma for tuples

Let `K` be a well-order of regular uncountable cofinality whose initial segments are smaller than
its cofinality. Let `Ks` be a set of sequences `F : ℕ → (Fin m → K)` (equivalently, `m`-tuples
of sequences in `K`) which is closed in the product of discrete topologies, and let
`W = {α | ∃ F ∈ Ks, every coordinate sequence of F has f* = α}`. If `W` is stationary, then there
is a club `C` with `C ∩ StarSet K ⊆ W` (`exists_club_subset_W`).

This is Lemma 3.2 of J. Cao and A. H. Tomita, *Baire spaces, Tychonoff powers and the Vietoris
topology*, Proc. Amer. Math. Soc. 135 (2007), stated there without proof as an analogue of
Lemma 1 of W. G. Fleissner and K. Kunen, *Barely Baire spaces*, Fund. Math. 101 (1978), 229–240
(both read directly). The proof below is our reconstruction of the Fleissner–Kunen proof,
adapted to tuples: a finite prefix `P` is *good* if the set `W P` of values `α` attained by
members of `Ks` extending `P` is stationary. Given a good `P` and a bound `γ`, the
pressing-down lemma and the smallness of the initial segments give a good proper extension of
`P` with an entry `≥ γ` in each coordinate (`exists_good_ext`). The closure points `C` of the
resulting choice function form a club, and for `δ ∈ C` that is the supremum of an `ω`-sequence,
iterating the extensions along that sequence and using the closedness of `Ks` produces a member
of `Ks` all of whose coordinates have `f* = δ`.

Fleissner and Kunen state the conclusion for points of countable cofinality; the same argument
works for every element of the form `γ*`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal Order

namespace TopologyByExample.OpenProblems.Solutions.WijsmanBaire

universe u

variable {K : Type u} [LinearOrder K] {m : ℕ}

/-- `F` extends the finite prefix `P`. -/
def Ext (F : ℕ → Fin m → K) (P : List (Fin m → K)) : Prop :=
  ∀ i (h : i < P.length), F i = P[i]

/-- Every coordinate sequence of `F` has `f* = α`. -/
def StarAll (F : ℕ → Fin m → K) (α : K) : Prop :=
  ∀ j, IsStar (fun i => F i j) α

/-- The set of values `α` attained by members of `Ks` extending `P`. -/
def Wset (Ks : Set (ℕ → Fin m → K)) (P : List (Fin m → K)) : Set K :=
  {α | ∃ F ∈ Ks, Ext F P ∧ StarAll F α}

/-- `Ks` is closed in the product of discrete topologies. -/
def PrefixClosed (Ks : Set (ℕ → Fin m → K)) : Prop :=
  ∀ F, (∀ ℓ, ∃ G ∈ Ks, ∀ i < ℓ, G i = F i) → F ∈ Ks

/-- All entries of the prefix `P` are at most `ρ`. -/
def EntriesLe (P : List (Fin m → K)) (ρ : K) : Prop :=
  ∀ c ∈ P, ∀ j, c j ≤ ρ

/-- The prefix of length `ℓ` of `F`. -/
def pre (F : ℕ → Fin m → K) (ℓ : ℕ) : List (Fin m → K) := List.ofFn fun i : Fin ℓ => F i

omit [LinearOrder K] in
theorem length_pre (F : ℕ → Fin m → K) (ℓ : ℕ) : (pre F ℓ).length = ℓ := List.length_ofFn

omit [LinearOrder K] in
theorem getElem_pre (F : ℕ → Fin m → K) (ℓ i : ℕ) (h : i < (pre F ℓ).length) :
    (pre F ℓ)[i] = F i := by
  simp [pre]

omit [LinearOrder K] in
theorem ext_pre (F : ℕ → Fin m → K) (ℓ : ℕ) : Ext F (pre F ℓ) :=
  fun i h => (getElem_pre F ℓ i h).symm

/-- A finite set of elements below `δ`, together with `γ < δ`, has an upper bound below `δ`. -/
theorem exists_bound_lt (P : List (Fin m → K)) {γ δ : K} (hγ : γ < δ)
    (hP : ∀ c ∈ P, ∀ j, c j < δ) : ∃ ξ < δ, γ ≤ ξ ∧ EntriesLe P ξ := by
  induction P with
  | nil => exact ⟨γ, hγ, le_rfl, by simp [EntriesLe]⟩
  | cons c P ih =>
    obtain ⟨ξ, hξ, hγξ, hPξ⟩ := ih fun c' hc' j => hP c' (List.mem_cons_of_mem _ hc') j
    have hfin : (Set.range c).Finite := Set.finite_range c
    obtain ⟨ξ', hξ', hξξ', hcξ'⟩ : ∃ ξ' < δ, ξ ≤ ξ' ∧ ∀ j, c j ≤ ξ' := by
      induction m with
      | zero => exact ⟨ξ, hξ, le_rfl, fun j => j.elim0⟩
      | succ k _ =>
        obtain ⟨j₀, hj₀⟩ := Finite.exists_max c
        refine ⟨max ξ (c j₀), max_lt hξ (hP c (List.mem_cons_self) j₀), le_max_left _ _,
          fun j => (hj₀ j).trans (le_max_right _ _)⟩
    refine ⟨ξ', hξ', hγξ.trans hξξ', ?_⟩
    intro c' hc' j
    rcases List.mem_cons.1 hc' with rfl | hc'
    · exact hcξ' j
    · exact (hPξ c' hc' j).trans hξξ'

variable [WellFoundedLT K]

omit [WellFoundedLT K] in
/-- A family of fewer than `cof K` elements is bounded. -/
theorem exists_gt_of_mk_lt {ι : Type u} (g : ι → K) (h : #ι < cof K) : ∃ b, ∀ i, g i < b := by
  by_contra hne
  simp only [not_exists, not_forall, not_lt] at hne
  have hc : IsCofinal (range g) := fun a => by
    obtain ⟨i, hi⟩ := hne a
    exact ⟨g i, ⟨i, rfl⟩, hi⟩
  exact (cof_le hc).not_gt (mk_range_le.trans_lt h)

omit [WellFoundedLT K] in
/-- The prefixes with entries at most `ρ` are fewer than `cof K`. -/
theorem mk_entriesLe_lt (hK : ℵ₀ < cof K) (hsmall : ∀ ρ : K, #(Iic ρ) < cof K) (ρ : K) :
    #{P : List (Fin m → K) // EntriesLe P ρ} < cof K := by
  let φ : List (Fin m → Iic ρ) → List (Fin m → K) := List.map fun c j => (c j).val
  have hsub : {P : List (Fin m → K) | EntriesLe P ρ} ⊆ range φ := by
    intro P hP
    induction P with
    | nil => exact ⟨[], rfl⟩
    | cons c P ih =>
      obtain ⟨L, hL⟩ := ih fun c' hc' j => hP c' (List.mem_cons_of_mem _ hc') j
      exact ⟨(fun j => ⟨c j, hP c List.mem_cons_self j⟩) :: L, by simp [φ, ← hL]⟩
  have h1 : #{P : List (Fin m → K) // EntriesLe P ρ} ≤ #(List (Fin m → Iic ρ)) :=
    (mk_le_mk_of_subset hsub).trans mk_range_le
  refine h1.trans_lt ((mk_list_le_max _).trans_lt (max_lt hK ?_))
  rw [mk_arrow, lift_uzero, Cardinal.mk_fin, lift_natCast]
  rcases lt_or_ge #(Iic ρ) ℵ₀ with hlt | hge
  · exact (power_lt_aleph0 hlt (natCast_lt_aleph0 (n := m))).trans hK
  · exact (power_nat_le hge).trans_lt (hsmall ρ)

/-- A prefix is *good* if the set of values attained by members of `Ks` extending it is
stationary. -/
def Good (Ks : Set (ℕ → Fin m → K)) (P : List (Fin m → K)) : Prop := IsStationary (Wset Ks P)

variable [IsRegularCardinalOrder K] [NoMaxOrder K] [Nonempty K]

omit [Nonempty K] in
/-- **Extension step.** A good prefix has, for every `γ`, a good proper extension with an entry
`≥ γ` in each coordinate. -/
theorem exists_good_ext (hK : ℵ₀ < cof K) (hsmall : ∀ ρ : K, #(Iic ρ) < cof K)
    {Ks : Set (ℕ → Fin m → K)} {P : List (Fin m → K)} (hP : Good Ks P) (γ : K) :
    ∃ P' : List (Fin m → K), Good Ks P' ∧ P.length < P'.length ∧
      (∀ i (h : i < P.length), ∃ h' : i < P'.length, P'[i] = P[i]) ∧
      ∀ j, ∃ i, ∃ h : i < P'.length, γ ≤ P'[i] j := by
  have hK' : cof K ≠ ℵ₀ := hK.ne'
  let S := Wset Ks P ∩ Ioi γ
  have hS : IsStationary S := fun t ht => by
    obtain ⟨α, hαW, hαt, hαγ⟩ := hP (ht.inter_Ioi γ)
    exact ⟨α, ⟨hαW, hαγ⟩, hαt⟩
  choose! F hFK hFext hFstar using fun α (hα : α ∈ Wset Ks P) => hα
  choose! n hn using fun α (hα : α ∈ S) (j : Fin m) => (hFstar α hα.1 j).2 γ hα.2
  let ℓ : K → ℕ := fun α => P.length + 1 + Finset.univ.sup (n α)
  have hnℓ : ∀ α j, n α j < ℓ α := fun α j => by
    have := Finset.le_sup (f := n α) (Finset.mem_univ j)
    simp only [ℓ]; omega
  let t : K → List (Fin m → K) := fun α => pre (F α) (ℓ α)
  have hρ : ∀ α ∈ S, ∃ ρ < α, EntriesLe (t α) ρ := fun α hα =>
    (exists_bound_lt (t α) hα.2 fun c hc j => by
      obtain ⟨i, rfl⟩ := List.mem_ofFn.1 hc
      exact (hFstar α hα.1 j).1 i).imp fun _ h => ⟨h.1, h.2.2⟩
  choose! ρ hρlt hρle using hρ
  obtain ⟨ρ₀, hρ₀⟩ := exists_isStationary_preimage_singleton hK' hS hρlt
  have hcover : S ∩ ρ ⁻¹' {ρ₀} ⊆ ⋃ Q : {P : List (Fin m → K) // EntriesLe P ρ₀},
      (S ∩ ρ ⁻¹' {ρ₀}) ∩ {α | t α = Q.val} := by
    intro α hα
    have hle : EntriesLe (t α) ρ₀ := (show ρ α = ρ₀ from hα.2) ▸ hρle α hα.1
    exact mem_iUnion.2 ⟨⟨t α, hle⟩, hα, rfl⟩
  obtain ⟨⟨Q, _⟩, hQ⟩ := (isStationary_iUnion_iff hK'
    (by rw [lift_id, lift_id]; exact mk_entriesLe_lt hK hsmall ρ₀)).1 (hρ₀.mono hcover)
  obtain ⟨α, ⟨⟨hαS, -⟩, hαQ⟩⟩ := hQ.nonempty
  simp only [mem_ofPred_eq] at hαQ
  subst hαQ
  refine ⟨t α, hQ.mono ?_, ?_, ?_, fun j => ⟨n α j, by simp [t, length_pre, hnℓ], ?_⟩⟩
  · rintro β ⟨⟨hβS, -⟩, hβt⟩
    simp only [mem_ofPred_eq] at hβt
    exact ⟨F β, hFK β hβS.1, hβt ▸ ext_pre (F β) (ℓ β), hFstar β hβS.1⟩
  · simp only [t, length_pre, ℓ]; omega
  · intro i hi
    refine ⟨by simp only [t, length_pre, ℓ]; omega, ?_⟩
    rw [getElem_pre, hFext α hαS.1 i hi]
  · rw [getElem_pre]
    exact hn α hαS j

/-- **Fleissner–Kunen lemma for tuples** (Cao–Tomita, Lemma 3.2). -/
theorem exists_club_subset_W (hK : ℵ₀ < cof K) (hsmall : ∀ ρ : K, #(Iic ρ) < cof K)
    {Ks : Set (ℕ → Fin m → K)} (hcl : PrefixClosed Ks) (hW : IsStationary (Wset Ks [])) :
    ∃ C : Set K, IsClub C ∧ ∀ δ ∈ C, δ ∈ StarSet K → δ ∈ Wset Ks [] := by
  classical
  have hK' : cof K ≠ ℵ₀ := hK.ne'
  -- the choice function
  have hext := fun (P : List (Fin m → K)) (hP : Good Ks P) (γ : K) =>
    exists_good_ext hK hsmall hP γ
  let θ : List (Fin m → K) → K → List (Fin m → K) := fun P γ =>
    if hP : Good Ks P then (hext P hP γ).choose else P
  have hθ : ∀ P γ, Good Ks P → Good Ks (θ P γ) ∧ P.length < (θ P γ).length ∧
      (∀ i (h : i < P.length), ∃ h' : i < (θ P γ).length, (θ P γ)[i] = P[i]) ∧
      ∀ j, ∃ i, ∃ h : i < (θ P γ).length, γ ≤ (θ P γ)[i] j := by
    intro P γ hP
    have e : θ P γ = (hext P hP γ).choose := by simp only [θ, hP, ↓reduceDIte]
    rw [e]
    exact (hext P hP γ).choose_spec
  -- the bound function
  have hbound : ∀ ξ : K, ∃ b, ∀ P, EntriesLe P ξ → ∀ γ ≤ ξ, ∀ c ∈ θ P γ, ∀ j, c j < b := by
    intro ξ
    let ι := {P : List (Fin m → K) // EntriesLe P ξ} × Iic ξ
    have hι : #ι < cof K := by
      simp only [ι, mk_prod, lift_id]
      exact mul_lt_of_lt hK.le (mk_entriesLe_lt hK hsmall ξ) (hsmall ξ)
    have hfin : ∀ L : List (Fin m → K), ∃ b, ∀ c ∈ L, ∀ j, c j < b := fun L => by
      obtain ⟨b, hb⟩ := exists_gt_of_finite (s := ⋃ c ∈ L, range c)
        (L.finite_toSet.biUnion fun c _ => finite_range c)
      exact ⟨b, fun c hc j => hb _ (mem_iUnion₂.2 ⟨c, hc, j, rfl⟩)⟩
    choose bL hbL using hfin
    obtain ⟨b, hb⟩ := exists_gt_of_mk_lt (fun q : ι => bL (θ q.1.val q.2.val)) hι
    exact ⟨b, fun P hP γ hγ c hc j => (hbL _ c hc j).trans (hb (⟨P, hP⟩, ⟨γ, hγ⟩))⟩
  choose h hh using hbound
  let C : Set K := {δ | ∀ ξ < δ, δ ∈ Ici (h ξ)}
  refine ⟨C, IsClub.diag hK' fun ξ => isClub_Ici (h ξ), fun δ hδC ⟨γs, hγs⟩ => ?_⟩
  -- iterate the extensions along `γs`
  let Pk : ℕ → List (Fin m → K) := fun k => Nat.rec [] (fun k Q => θ Q (γs k)) k
  have hPk_succ : ∀ k, Pk (k + 1) = θ (Pk k) (γs k) := fun k => rfl
  have hinv : ∀ k, Good Ks (Pk k) ∧ k ≤ (Pk k).length ∧ ∀ c ∈ Pk k, ∀ j, c j < δ := by
    intro k
    induction k with
    | zero => exact ⟨hW, le_rfl, by simp [Pk]⟩
    | succ k ih =>
      obtain ⟨hg, hlen, hlt⟩ := ih
      obtain ⟨hg', hlen', -, -⟩ := hθ _ (γs k) hg
      obtain ⟨ξ, hξδ, hγξ, hPξ⟩ := exists_bound_lt (Pk k) (hγs.1 k) hlt
      refine ⟨hPk_succ k ▸ hg', by rw [hPk_succ]; omega, fun c hc j => ?_⟩
      rw [hPk_succ] at hc
      exact (hh ξ (Pk k) hPξ (γs k) hγξ c hc j).trans_le (hδC ξ hξδ)
  have hcons : ∀ k k', k ≤ k' → ∀ i (hi : i < (Pk k).length),
      ∃ hi' : i < (Pk k').length, (Pk k')[i] = (Pk k)[i] := by
    intro k k' hkk'
    induction hkk' with
    | refl => exact fun i hi => ⟨hi, rfl⟩
    | step _ ih =>
      intro i hi
      obtain ⟨hi', heq⟩ := ih i hi
      obtain ⟨-, -, hagree, -⟩ := hθ _ (γs _) (hinv _).1
      obtain ⟨hi'', heq'⟩ := hagree i hi'
      exact ⟨hPk_succ _ ▸ hi'', by simp only [hPk_succ]; rw [heq', heq]⟩
  have hlen : ∀ i, i < (Pk (i + 1)).length := fun i => by have := (hinv (i + 1)).2.1; omega
  let F : ℕ → Fin m → K := fun i => (Pk (i + 1))[i]'(hlen i)
  have hF : ∀ k, Ext F (Pk k) := by
    intro k i hi
    rcases le_total k (i + 1) with hk | hk
    · obtain ⟨_, heq⟩ := hcons k (i + 1) hk i hi
      exact heq
    · obtain ⟨_, heq⟩ := hcons (i + 1) k hk i (hlen i)
      exact heq.symm
  refine ⟨F, hcl F fun ℓ => ?_, fun i h => absurd h (Nat.not_lt_zero _), fun j => ⟨fun i => ?_,
    fun β hβ => ?_⟩⟩
  · obtain ⟨_, G, hGK, hGext, -⟩ := (hinv ℓ).1.nonempty
    refine ⟨G, hGK, fun i hi => ?_⟩
    have hi' : i < (Pk ℓ).length := hi.trans_le (hinv ℓ).2.1
    rw [hGext i hi', hF ℓ i hi']
  · exact (hinv (i + 1)).2.2 _ (List.getElem_mem _) j
  · obtain ⟨k, hk⟩ := hγs.2 β hβ
    obtain ⟨-, -, -, hent⟩ := hθ _ (γs k) (hinv k).1
    obtain ⟨i, hi, hγi⟩ := hent j
    refine ⟨i, hk.trans ?_⟩
    have hi' : i < (Pk (k + 1)).length := hi
    have e := hF (k + 1) i hi'
    have hγi' : γs k ≤ (Pk (k + 1))[i] j := hγi
    rw [← e] at hγi'
    exact hγi'

end TopologyByExample.OpenProblems.Solutions.WijsmanBaire
