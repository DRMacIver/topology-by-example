/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.IndependentSplitting.Ultrafilter

/-!
# Nonempty traces with nonempty limits

Suppose that a transitive model of the continuum hypothesis contains a guessing sequence for the
subsets of `ω₁`, together with bits which differ from the values of a branch at stationarily many
places where the guess is correct. For the guess at `δ` let `E_δ` consist of the numbers `j` for
which the `j`-th guessed trace does not hit `δ` if the value of the branch differs from the bit.
An ultrafilter which avoids the sets `E_δ` whenever possible gives limits to sequences
of traces covered by stationary sets with finite supplements. We can choose the ultrafilter
before checking the covering hypothesis, even if it only holds for some sequences.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel CccPrecaliber
open TopologyByExample.Forcing (isOrdinal_omega)

variable {N : Set ZFSet.{u}} [TransitiveModel N] {A c U V O e g s r h : ZFSet.{u}}

/-- The set `V` codes a sequence of nonempty traces, indexed by the members of `J`. -/
structure IsTraceSeq (N : Set ZFSet.{u}) [TransitiveModel N] (e h J V : ZFSet.{u}) : Prop where
  trace : ∀ j ∈ J, Trace (aleph1In N) e h {x | ZFSet.pair j x ∈ V}
  nonempty : ∀ j ∈ J, ∃ β, ZFSet.pair j β ∈ V

/-- The ultrafilter with base `U` gives a nonempty limit to each sequence of nonempty traces. -/
def HasLimits (N : Set ZFSet.{u}) [TransitiveModel N] (e h U : ZFSet.{u}) : Prop :=
  ∀ V ∈ N, IsTraceSeq N e h ZFSet.omega V → ∃ β ∈ aleph1In N, ∃ D ∈ U, ∀ j ∈ D, ZFSet.pair j β ∈ V

/-- Every sequence of traces either has a limit along the ultrafilter or eventually misses
a stationary set of targets along a member of the ultrafilter. -/
def HasAlternatives (N : Set ZFSet.{u}) [TransitiveModel N] (e h U : ZFSet.{u}) : Prop :=
  ∀ V ∈ N, IsTraceSeq N e h ZFSet.omega V →
    (∃ β ∈ aleph1In N, ∃ D ∈ U, ∀ j ∈ D, ZFSet.pair j β ∈ V) ∨
      ∃ S ∈ N, IsStationaryIn N S ∧ ∃ D ∈ U, ∃ m ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u},
        j ∈ D → m ∈ j → ∀ δ ∈ S, ¬ Strikes e h {x | ZFSet.pair j x ∈ V} δ

/-- The two indices for the sets which form a branch, and the natural numbers. -/
noncomputable def slots : ZFSet.{u} :=
  insert (insert ZFSet.omega ZFSet.omega) (insert ZFSet.omega ZFSet.omega)

theorem omega_mem_slots : ZFSet.omega.{u} ∈ slots :=
  ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)

theorem succ_omega_mem_slots : insert ZFSet.omega ZFSet.omega ∈ slots.{u} := ZFSet.mem_insert _ _

theorem mem_slots {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) : n ∈ slots :=
  ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hn)

theorem slots_mem (N : Set ZFSet.{u}) [TransitiveModel N] : slots ∈ N :=
  have h := insert_mem (omega_mem (M := N)) omega_mem
  insert_mem h h

/-- The section of `A` at `δ` is equal to `V` below `δ`. -/
def Guesses (A V δ : ZFSet.{u}) : Prop :=
  ∀ i ∈ slots, ∀ η ∈ δ, ZFSet.pair δ (ZFSet.pair i η) ∈ A ↔ ZFSet.pair i η ∈ V

/-- The set `A` guesses the subsets of `slots × ω₁` of the model at places where the bit given by
`c` differs from the value of a given set in the class `K`. -/
def CoinGuess (N : Set ZFSet.{u}) [TransitiveModel N] (K : Set ZFSet.{u}) (A c : ZFSet.{u}) :
    Prop :=
  ∀ V ∈ N, ∀ s ∈ K, ∀ C ∈ N, IsClubIn N C → ∃ δ ∈ C, Guesses A V δ ∧ (δ ∈ c ↔ δ ∉ s)

/-- The guessed trace with index `j` hits `δ`, if the value of the branch at `δ` differs from the
bit at `δ`. -/
private def Reaches (N : Set ZFSet.{u}) [TransitiveModel N] (A c e g δ j : ZFSet.{u}) : Prop :=
  ∃ η ∈ δ, ZFSet.pair δ (ZFSet.pair j η) ∈ A ∧ ∃ n ∈ ZFSet.omega.{u},
    ZFSet.pair (ZFSet.pair δ η) n ∈ e ∧
    (∀ ζ ∈ δ, ZFSet.pair δ (ZFSet.pair j ζ) ∈ A → ∀ m ∈ n, ZFSet.pair (ZFSet.pair δ ζ) m ∉ e) ∧
    ∃ a ∈ powersetIn N (aleph1In N), ∃ b ∈ powersetIn N (aleph1In N), a ⊆ δ ∧ b ⊆ δ ∧
      (∀ ζ ∈ δ, ζ ∈ a ↔ ZFSet.pair δ (ZFSet.pair ZFSet.omega ζ) ∈ A) ∧
      (∀ ζ ∈ δ, ζ ∈ b ↔ ZFSet.pair δ (ZFSet.pair (insert ZFSet.omega ZFSet.omega) ζ) ∈ A) ∧
      (ZFSet.pair (ZFSet.pair δ (ZFSet.pair a b)) n ∈ g ↔ δ ∈ c)

private theorem definable_reaches (hA : A ∈ N) (hc : c ∈ N) (he : e ∈ N) (hg : g ∈ N) :
    Definable2 N (Reaches N A c e g) := by
  have hw := omega_mem (M := N)
  have hw1 : insert ZFSet.omega ZFSet.omega ∈ N := insert_mem hw hw
  have hP := powersetIn_mem (aleph1In_mem (M := N))
  unfold Reaches
  tvdef

/-- At a place where the guess is correct, the relation says that the trace hits `δ`. -/
private theorem reaches_iff (hi : IsIndexing (aleph1In N) e) (hs : s ∈ N) (hr : r ∈ N)
    (hh : IsBranchSet (aleph1In N) g s r h) {δ j : ZFSet.{u}} (hδ : δ ∈ aleph1In N)
    (hj : j ∈ ZFSet.omega.{u}) (hG : Guesses A V δ)
    (hVs : ∀ η ∈ aleph1In N, ZFSet.pair ZFSet.omega η ∈ V ↔ η ∈ s)
    (hVr : ∀ η ∈ aleph1In N, ZFSet.pair (insert ZFSet.omega ZFSet.omega) η ∈ V ↔ η ∈ r)
    (hc : δ ∈ c ↔ δ ∉ s) :
    Reaches N A c e g δ j ↔ Strikes e h {x | ZFSet.pair j x ∈ V} δ := by
  have hO := aleph1In_mem (M := N)
  have hδN := trans hO hδ
  have hsub {η : ZFSet.{u}} (hη : η ∈ δ) := mem_aleph1_trans hη hδ
  have hsd {t : ZFSet.{u}} (ht : t ∈ N) : t ∩ δ ∈ powersetIn N (aleph1In N) :=
    (mem_powersetIn hO).mpr ⟨inter_mem ht hδN, fun x hx ↦ hsub (ZFSet.mem_inter.mp hx).2⟩
  have hbit (n : ℕ) : ZFSet.pair δ (zfNat n) ∈ h ↔
      (ZFSet.pair (ZFSet.pair δ (ZFSet.pair (s ∩ δ) (r ∩ δ))) (zfNat n) ∈ g ↔ δ ∈ c) := by
    rw [hh δ hδ _ (zfNat_mem_omega n), hc]
    tauto
  have hGj {η : ZFSet.{u}} (hη : η ∈ δ) := hG j (mem_slots hj) η hη
  have hmin {η : ZFSet.{u}} (hη : η ∈ δ) : (∀ ζ ∈ δ, ZFSet.pair δ (ZFSet.pair j ζ) ∈ A →
      ∀ m ∈ zfNat (idx e δ η), ZFSet.pair (ZFSet.pair δ ζ) m ∉ e) ↔
        ∀ ζ ∈ {x | ZFSet.pair j x ∈ V}, ζ ∈ δ → idx e δ η ≤ idx e δ ζ := by
    refine ⟨fun h1 ζ hζ hζδ ↦ ?_, fun h1 ζ hζδ hζ m hm hp ↦ ?_⟩
    · by_contra hlt
      exact h1 ζ hζδ ((hGj hζδ).mpr hζ) _ (zfNat_mem_iff.mpr (not_le.mp hlt))
        ((hi.pair_mem_iff hδ hζδ).mpr rfl)
    · obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hm)
      obtain rfl := (hi.pair_mem_iff hδ hζδ).mp hp
      exact (h1 ζ ((hGj hζδ).mp hζ) hζδ).not_gt (zfNat_mem_iff.mp hm)
  constructor
  · rintro ⟨η, hη, h1, n, hn, h2, h3, a, -, b, -, ha, hb, ha', hb', h4⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain rfl := (hi.pair_mem_iff hδ hη).mp h2
    have has : a = s ∩ δ := ZFSet.ext fun x ↦ ⟨fun hx ↦ ZFSet.mem_inter.mpr
      ⟨(hVs x (hsub (ha hx))).mp ((hG _ omega_mem_slots x (ha hx)).mp ((ha' x (ha hx)).mp hx)),
        ha hx⟩, fun hx ↦ by
      obtain ⟨h5, h6⟩ := ZFSet.mem_inter.mp hx
      exact (ha' x h6).mpr ((hG _ omega_mem_slots x h6).mpr ((hVs x (hsub h6)).mpr h5))⟩
    have hbr : b = r ∩ δ := ZFSet.ext fun x ↦ ⟨fun hx ↦ ZFSet.mem_inter.mpr
      ⟨(hVr x (hsub (hb hx))).mp ((hG _ succ_omega_mem_slots x (hb hx)).mp
        ((hb' x (hb hx)).mp hx)), hb hx⟩, fun hx ↦ by
      obtain ⟨h5, h6⟩ := ZFSet.mem_inter.mp hx
      exact (hb' x h6).mpr ((hG _ succ_omega_mem_slots x h6).mpr ((hVr x (hsub h6)).mpr h5))⟩
    subst has hbr
    exact ⟨η, (hGj hη).mp h1, hη, (hbit _).mpr h4, (hmin hη).mp h3⟩
  · rintro ⟨η, h1, hη, h2, h3⟩
    refine ⟨η, hη, (hGj hη).mpr h1, _, zfNat_mem_omega _, (hi.pair_mem_iff hδ hη).mpr rfl,
      (hmin hη).mpr h3, s ∩ δ, hsd hs, r ∩ δ, hsd hr, fun x hx ↦ (ZFSet.mem_inter.mp hx).2,
      fun x hx ↦ (ZFSet.mem_inter.mp hx).2, fun ζ hζ ↦ ?_, fun ζ hζ ↦ ?_, (hbit _).mp h2⟩
    · rw [hG _ omega_mem_slots ζ hζ, hVs ζ (hsub hζ), ZFSet.mem_inter, and_iff_left hζ]
    · rw [hG _ succ_omega_mem_slots ζ hζ, hVr ζ (hsub hζ), ZFSet.mem_inter, and_iff_left hζ]

/-- The guessing sequence gives a single ultrafilter working along all old branches. -/
theorem exists_hasAlternatives (hCH : CHIn N) (hi : IsIndexing (aleph1In N) e) (he : e ∈ N)
    (hg : g ∈ N) {K : Set ZFSet.{u}} (hK : K ⊆ N) (hA : A ∈ N) (hc : c ∈ N)
    (hG : CoinGuess N K A c) :
    ∃ U ∈ N, IsUltraBase N U ∧ ∀ s ∈ K, ∀ r ∈ K, ∀ h ∈ N, IsBranchSet (aleph1In N) g s r h →
      HasAlternatives N e h U := by
  have hw := omega_mem (M := N)
  have hw1 : insert ZFSet.omega ZFSet.omega ∈ N := insert_mem hw hw
  have hO := aleph1In_mem (M := N)
  have hFin := finSubsetsIn_mem hO
  have hPw := powersetIn_mem hw
  have hsl := slots_mem N
  have hR := definable_reaches hA hc he hg
  let E := ZFSet.pairSep (fun δ j ↦ ¬ Reaches N A c e g δ j) (aleph1In N) ZFSet.omega
  have hE : E ∈ N := pairSep_mem (by tvdef [hR]) hO hw
  have hEm {δ j : ZFSet.{u}} (hδ : δ ∈ aleph1In N) (hj : j ∈ ZFSet.omega.{u}) :
      ZFSet.pair δ j ∈ E ↔ ¬ Reaches N A c e g δ j :=
    pair_mem_pairSep.trans (by simp [hδ, hj])
  obtain ⟨U, hU, hUb, T, hT, hTU, hTm, hTE⟩ := exists_ultraBase hCH hE
  refine ⟨U, hU, hUb, fun s hsK r hrK h hh hb W hW ht ↦ ?_⟩
  have hs := hK hsK
  have hr := hK hrK
  -- the sequence of traces together with the branch
  let V := ZFSet.pairSep (fun i η ↦ (i ∈ ZFSet.omega ∧ ZFSet.pair i η ∈ W) ∨
    (i = ZFSet.omega ∧ η ∈ s) ∨ (i = insert ZFSet.omega ZFSet.omega ∧ η ∈ r)) slots (aleph1In N)
  have hV : V ∈ N := pairSep_mem (by tvdef) hsl hO
  have hw0 : ZFSet.omega.{u} ∉ ZFSet.omega.{u} := ZFSet.mem_irrefl _
  have hw2 : insert ZFSet.omega ZFSet.omega ∉ ZFSet.omega.{u} := fun h ↦
    ZFSet.mem_asymm h (ZFSet.mem_insert _ _)
  have hw3 : insert ZFSet.omega ZFSet.omega ≠ ZFSet.omega.{u} := fun h ↦ by
    have h1 : ZFSet.omega.{u} ∈ insert ZFSet.omega.{u} ZFSet.omega := ZFSet.mem_insert _ _
    rw [h] at h1
    exact hw0 h1
  have hVm {i η : ZFSet.{u}} : ZFSet.pair i η ∈ V ↔ _ := pair_mem_pairSep
  have hVs : ∀ η ∈ aleph1In N, ZFSet.pair ZFSet.omega η ∈ V ↔ η ∈ s := fun η hη ↦
    hVm.trans (by simp [hη, omega_mem_slots, hw0, hw3.symm])
  have hVr : ∀ η ∈ aleph1In N, ZFSet.pair (insert ZFSet.omega ZFSet.omega) η ∈ V ↔ η ∈ r :=
    fun η hη ↦ hVm.trans (by simp [hη, succ_omega_mem_slots, hw2, hw3])
  have hVW {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega.{u}) :
      {x | ZFSet.pair j x ∈ V} = {x | ZFSet.pair j x ∈ W} := by
    ext η
    refine hVm.trans ⟨fun ⟨_, _, h⟩ ↦ ?_, fun h ↦ ⟨mem_slots hj, (ht.trace j hj).subset h,
      .inl ⟨hj, h⟩⟩⟩
    rcases h with h | ⟨rfl, -⟩ | ⟨rfl, -⟩
    exacts [h.2, (hw0 hj).elim, (hw2 hj).elim]
  have hstr {δ j : ZFSet.{u}} (hδ : δ ∈ aleph1In N) (hj : j ∈ ZFSet.omega.{u})
      (hG : Guesses A V δ) (hc : δ ∈ c ↔ δ ∉ s) :
      ZFSet.pair δ j ∈ E ↔ ¬ Strikes e h {x | ZFSet.pair j x ∈ W} δ := by
    rw [hEm hδ hj, reaches_iff hi hs hr hb hδ hj hG hVs hVr hc, hVW hj]
  refine or_iff_not_imp_left.mpr ?_
  intro hno
  push Not at hno
  -- the places where the guess is correct
  let S := ZFSet.sep (fun δ ↦ Guesses A V δ ∧ (δ ∈ c ↔ δ ∉ s)) (aleph1In N)
  have hS : S ∈ N := sep_mem_of_definable (by unfold Guesses; tvdef) hO
  have hSs : IsStationaryIn N S := ⟨ZFSet.sep_subset, fun C hC hCc ↦ by
    obtain ⟨δ, hδ, h⟩ := hG V hV s hsK C hC hCc
    exact ⟨δ, ZFSet.mem_sep.mpr ⟨hCc.1 hδ, h⟩, hδ⟩⟩
  have hTN {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) := hTm ξ hξ
  obtain ⟨L, hL, hsL⟩ := hSs.press_finite hS (R := fun L δ ↦ ∃ m ∈ ZFSet.omega.{u},
    ∀ j ∈ ZFSet.omega.{u}, m ∈ j → (∀ ξ ∈ L, ∃ B ∈ powersetIn N ZFSet.omega.{u},
      ZFSet.pair ξ B ∈ T ∧ j ∈ B) → ZFSet.pair δ j ∈ E) (by tvdef) fun δ hδ ↦ by
    obtain ⟨hδ1, hδG, hδc⟩ := ZFSet.mem_sep.mp hδ
    rcases hTE δ hδ1 with ⟨L, hL, hLδ, m, hm, h1⟩ | h1
    · exact ⟨L, hL, hLδ, m, hm, fun j hj hmj h2 ↦ h1 j hj hmj fun ξ hξ ↦
        (hTN (subset_of_mem_finSubsetsIn hO hL hξ) j).mpr (h2 ξ hξ)⟩
    · obtain ⟨j, hj, hjW⟩ := hno δ hδ1 _ (hTU δ hδ1)
      have hjw := (hUb.infinite _ (hTU δ hδ1)).1 hj
      exact (hjW ((ht.trace j hjw).mem_of_hits δ hδ1
        (not_not.mp (mt (hstr hδ1 hjw hδG hδc).mpr (h1 j hj))))).elim
  have hLN := mem_of_mem_finSubsetsIn hO hL
  obtain ⟨m, hm, hsm⟩ := hsL.press_countable (sep_mem_of_definable (by tvdef) hS) hw
    isCountableIn_omega (R := fun m δ ↦ ∀ j ∈ ZFSet.omega.{u}, m ∈ j →
      (∀ ξ ∈ L, ∃ B ∈ powersetIn N ZFSet.omega.{u}, ZFSet.pair ξ B ∈ T ∧ j ∈ B) →
        ZFSet.pair δ j ∈ E) (by tvdef) fun δ hδ ↦ (ZFSet.mem_sep.mp hδ).2
  have hmN := trans hw hm
  obtain ⟨D, hD, h2⟩ := hUb.exists_finite (finite_of_mem_finSubsetsIn hO hL)
    fun ξ hξ ↦ hTU ξ (subset_of_mem_finSubsetsIn hO hL hξ)
  refine ⟨_, sep_mem_of_definable (by tvdef) (sep_mem_of_definable (by tvdef) hS), hsm,
    D, hD, m, hm, fun j hjw hj hmj δ hδ ↦ ?_⟩
  obtain ⟨hδ, h5⟩ := ZFSet.mem_sep.mp hδ
  obtain ⟨hδ1, hδG, hδc⟩ := ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hδ).1
  exact (hstr hδ1 hjw hδG hδc).mp (h5 j hjw hmj fun ξ hξ ↦
    (hTN (subset_of_mem_finSubsetsIn hO hL hξ) j).mp (h2 ξ hξ hj))

/-- Stationary sets with finite supplements covering just the given sequence suffice. -/
theorem HasAlternatives.exists_limit (ha : HasAlternatives N e h U) (hUb : IsUltraBase N U)
    {W : ZFSet.{u}} (hW : W ∈ N) (ht : IsTraceSeq N e h ZFSet.omega W)
    (hc : ∀ S ∈ N, IsStationaryIn N S → ∃ F ∈ finSubsetsIn N (aleph1In N),
      ∀ j ∈ ZFSet.omega.{u}, (∃ η ∈ F, ZFSet.pair j η ∈ W) ∨
        ∃ δ ∈ S, Strikes e h {x | ZFSet.pair j x ∈ W} δ) :
    ∃ β ∈ aleph1In N, ∃ D ∈ U, ∀ j ∈ D, ZFSet.pair j β ∈ W := by
  have hw := omega_mem (M := N)
  have hO := aleph1In_mem (M := N)
  rcases ha W hW ht with h | ⟨S, hS, hSs, D₂, hD₂, m, hm, hmiss⟩
  · exact h
  obtain ⟨F, hF, hFw⟩ := hc S hS hSs
  by_contra! hno
  -- a member of the ultrafilter whose traces all miss `F`
  have hbad (β : ZFSet.{u}) (hβ : β ∈ aleph1In N) : ∃ D ∈ U, ∀ j ∈ D, ZFSet.pair j β ∉ W := by
    have hβN := trans hO hβ
    obtain ⟨D, hD, h1⟩ := hUb.decides (ZFSet.sep (fun j ↦ ZFSet.pair j β ∈ W) ZFSet.omega)
      (sep_mem_of_definable (by tvdef) hw)
    rcases h1 with h1 | h1
    · obtain ⟨j, hj, h2⟩ := hno β hβ D hD
      exact (h2 (ZFSet.mem_sep.mp (h1 j hj)).2).elim
    · exact ⟨D, hD, fun j hj h2 ↦ h1 j hj (ZFSet.mem_sep.mpr ⟨(hUb.infinite D hD).1 hj, h2⟩)⟩
  choose! f hf hfW using hbad
  obtain ⟨D₁, hD₁, h1⟩ := hUb.exists_finite (finite_of_mem_finSubsetsIn hO hF)
    fun β hβ ↦ hf β (subset_of_mem_finSubsetsIn hO hF hβ)
  obtain ⟨D, hD, h3, h4⟩ := hUb.directed D₁ hD₁ D₂ hD₂
  obtain ⟨j, hj, hmj⟩ := (hUb.infinite D hD).2 m hm
  have hjw := (hUb.infinite D hD).1 hj
  rcases hFw j hjw with ⟨η, hη, hηW⟩ | ⟨δ, hδ, hstrike⟩
  · exact hfW η (subset_of_mem_finSubsetsIn hO hF hη) j (h1 η hη (h3 hj)) hηW
  · exact hmiss j hjw (h4 hj) hmj δ hδ hstrike

/-- With full stationary covering, every sequence has a limit. -/
theorem HasAlternatives.hasLimits (ha : HasAlternatives N e h U) (hUb : IsUltraBase N U)
    (hi : IsIndexing (aleph1In N) e) (hcov : StationaryCoveringIn N e h) :
    HasLimits N e h U := by
  intro W hW ht
  refine ha.exists_limit hUb hW ht fun S hS hSs ↦ ?_
  obtain ⟨F, hF, hFw⟩ := hcov.exists_works hi hS hSs
  refine ⟨F, hF, fun j hj ↦ ?_⟩
  obtain ⟨β, hβ⟩ := ht.nonempty j hj
  obtain ⟨Q, -, hQS, hQc⟩ := hFw.covers hi ((ht.trace j hj).subset hβ)
  exact (coversBy_apply hQc (ht.trace j hj) hβ).imp_right fun ⟨δ, hδ, h⟩ ↦ ⟨δ, hQS hδ, h⟩

end TopologyByExample.IndependentSplitting
