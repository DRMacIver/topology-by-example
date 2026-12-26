/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints
public import TopologyByExample.Forcing.MillerModels.UltraApproximation
public import TopologyByExample.Forcing.RandomGuess.CodePoset
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.ProperPreservation.TotallyProper
import TopologyByExample.Forcing.RandomGuess.CodeSouslin
import TopologyByExample.Forcing.MillerModels.CodeInterpret

/-!
# P-points and the forcing which codes a set

The forcing which codes a set of countable ordinals preserves P-points, and it has the Laver
property modulo each P-point of a smaller model which generates an ultrafilter. In both proofs a
name of a sequence is guessed by countably many interpretations in the model, at all numbers in a
member of the ultrafilter. For P-points the interpretations of a subset of the natural numbers all
contain, or all omit, a member of the ultrafilter; for the Laver property the interpretations are
used so slowly that the number of guesses is as small as required.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit ProperIteration
open ProperPreservation UltraLaver Encodable
open scoped ENNReal

section Decide

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {ι r P Y A T : ZFSet.{u}}
  {U : ZFSet.{u} → Set ℕ} {κ : Type*} {x : κ → ℕ → Bool} {Z : Set κ} {F : Set ℕ}
  {Dc : Set ℕ → ℕ → ℕ → ℕ → Prop}

/-- Without requirements on the values there are states below all conditions. -/
private theorem statesBelow_empty (h : IsGround V ι r U) (hc : Catching V W U) (hY : Y ∈ W)
    (hPW : P ∈ W) (hP : IsCodes V W (points V U) (indices V Y) P) (hD : DecidesName P Dc)
    (hAW : A ∈ W) (hA : ∀ F e m a, Dc F e m a ↔ ZFSet.pair (natSet F)
      (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) (zfNat a)) ∈ A) (c : ℕ) :
    StatesBelow V P Dc {∅} c F := by
  intro F₁ _ hF₁
  obtain ⟨F', hF', hF'P, hr⟩ := hD.exists_reads h hc hY hPW hP hAW hA hF₁ 1
  obtain ⟨E, s, hE, hw, hW, hs, -⟩ := hr.exists_walkVal hP hF'P
  refine ⟨F', hF', E, s, hF'P, hE, hw, hW, hs, ∅, ZFSet.mem_singleton.mpr ?_,
    fun m hm ↦ hm.elim⟩
  refine (ZFSet.eq_empty _).mpr fun y hy ↦ ?_
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hy)
  exact zfNat_mem_natSet.mp hy

/-- Below each condition there is a condition such that states with one fixed value exist below all
stronger conditions. -/
private theorem exists_statesBelow (h : IsGround V ι r U) (hc : Catching V W U) (hY : Y ∈ W)
    (hPW : P ∈ W) (hP : IsCodes V W (points V U) (indices V Y) P) (hD : DecidesName P Dc)
    (hAW : A ∈ W) (hA : ∀ F e m a, Dc F e m a ↔ ZFSet.pair (natSet F)
      (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) (zfNat a)) ∈ A)
    (hv : ∀ {F e m a}, Dc F e m a → a = 0 ∨ a = 1) (hT : IsPPointIn W T) (hF : natSet F ∈ P) :
    ∃ F₁ ⊆ F, natSet F₁ ∈ P ∧ ∃ c, (c = 0 ∨ c = 1) ∧ StatesBelow V P Dc T c F₁ := by
  by_cases h1 : StatesBelow V P Dc T 1 F
  · exact ⟨F, subset_rfl, hF, 1, .inr rfl, h1⟩
  simp only [StatesBelow, not_forall] at h1
  obtain ⟨F₁, hF₁, hF₁P, h1⟩ := h1
  refine ⟨F₁, hF₁, hF₁P, 0, .inl rfl, fun F₂ hF₂ hF₂P ↦ ?_⟩
  obtain ⟨F', hF', hF'P, hr⟩ := hD.exists_reads h hc hY hPW hP hAW hA hF₂P 1
  obtain ⟨E, s, hE, hw, hW, hs, hval⟩ := hr.exists_walkVal hP hF'P
  let B : Set ℕ := {m | WalkVal Dc F' E s 0 m 1}
  have hB : natSet.{u} B ∈ W :=
    mem_of_ar (S := B) (ar_walkVal_place hAW hA (trans hPW hF'P) (hP.sub hE) s 1)
  rcases hT.dichotomy hB (natSet_subset _) with h2 | h2
  · exact (h1 ⟨F', hF'.trans hF₂, E, s, hF'P, hE, hw, hW, hs, B, h2, fun _ hm ↦ hm⟩).elim
  · refine ⟨F', hF', E, s, hF'P, hE, hw, hW, hs, Bᶜ, ?_, fun m hm ↦ ?_⟩
    · convert h2 using 1
      refine ZFSet.ext fun y ↦ ⟨fun hy ↦ ?_, fun hy ↦ ?_⟩
      · obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hy)
        exact ZFSet.mem_sdiff.mpr ⟨zfNat_mem_omega n,
          fun h ↦ zfNat_mem_natSet.mp hy (zfNat_mem_natSet.mp h)⟩
      · obtain ⟨hy, hn⟩ := ZFSet.mem_sdiff.mp hy
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
        exact zfNat_mem_natSet.mpr fun h ↦ hn (zfNat_mem_natSet.mpr h)
    · obtain ⟨a, ha⟩ := hval m
      obtain ⟨-, w, -, hw'⟩ := id ha
      rcases hv hw' with rfl | rfl
      · exact ha
      · exact (hm ha).elim

/-- An ultrafilter of the model generates itself. -/
private theorem generates_self (hT : IsPPointIn W T) : Generates W T := fun X hX hXω ↦ by
  rcases hT.dichotomy hX hXω with h | h
  · exact ⟨X, h, .inl fun _ h ↦ h⟩
  · refine ⟨_, h, .inr ((ZFSet.eq_empty _).mpr fun y hy ↦ ?_)⟩
    obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hy
    exact (ZFSet.mem_sdiff.mp h1).2 h2

/-- **Names of subsets.** Below each condition there is a condition which forces one fixed value at
all numbers in a member of a given P-point. -/
private theorem exists_value_mem (h : IsGround V ι r U) (hc : Catching V W U) (hY : Y ∈ W)
    (hPW : P ∈ W) (hP : IsCodes V W (points V U) (indices V Y) P) (hD : DecidesName P Dc)
    (hAW : A ∈ W) (hA : ∀ F e m a, Dc F e m a ↔ ZFSet.pair (natSet F)
      (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) (zfNat a)) ∈ A)
    (hv : ∀ {F e m a}, Dc F e m a → a = 0 ∨ a = 1) (hT : IsPPointIn W T) (hF : natSet F ∈ P) :
    ∃ G ⊆ F, natSet G ∈ P ∧ ∃ c, (c = 0 ∨ c = 1) ∧ ∃ B ∈ T, ∀ m : ℕ, zfNat m ∈ B →
      ∀ H ⊆ G, natSet H ∈ P → ∃ H' ⊆ H, natSet H' ∈ P ∧ Dc H' 0 m c := by
  have hAr := arithClosed_reals (V := W)
  have hω := omega_mem (M := W)
  obtain ⟨F₁, hF₁, hF₁P, c, hc01, hFb⟩ := exists_statesBelow h hc hY hPW hP hD hAW hA hv hT hF
  obtain ⟨val, Ok, hval, hOk, hgood, hread⟩ := exists_interpretations h hc hY hPW hP hD hAW hA
    hT.mem (fun B hB ↦ hT.subset hB) hF₁P hFb
  -- the places at which the interpretations have the value `c`
  obtain ⟨M, hM, hMv⟩ : ∃ Q : (ℕ × ℕ) × ℕ → Prop, Ar (reals W) Q ∧ ∀ n m a,
    val n m = a ↔ Q ((n, m), a) := ⟨_, hval, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨b, hb, hbr⟩ := exists_row_eq hAr (F := fun n ↦ {m | val n m = c}) (by
    have : Ar (reals W) fun p : ℕ × ℕ ↦ M (p, c) := by arith hAr [hM]
    exact this.of_iff fun p ↦ (hMv _ _ _).symm)
  have hrow (n : ℕ) : natSet.{u} (row b n) ∈ W := row_mem hAr hb n
  have hbW : natSet.{u} b ∈ W := hb
  have hOW : natSet.{u} {n | Ok n} ∈ W := mem_of_ar (S := {n | Ok n}) hOk
  obtain ⟨K, hK, hKr⟩ := exists_row_rel W
  have hKr (w : ZFSet.{u}) (hw : w ∈ powersetIn W ZFSet.omega) (n : ℕ) :
      K (natSet b) w (zfNat n) ↔ w = natSet (row b n) := by
    obtain ⟨hwW, hw⟩ := (mem_powersetIn hω).mp hw
    obtain ⟨S, rfl⟩ := exists_natSet hw
    rw [hKr b hb S hwW]
    exact ⟨fun h ↦ h ▸ rfl, fun h ↦ (natSet_injective h).symm⟩
  let C := ZFSet.sep (fun w ↦ ∃ n ∈ ZFSet.omega.{u}, n ∈ natSet.{u} {n | Ok n} ∧
    K (natSet b) w n) (powersetIn W ZFSet.omega)
  have hC : C ∈ W := sep_mem_of_definable (by zfdef [hK]) (powersetIn_mem hω)
  have hCi {w : ZFSet.{u}} (hw : w ∈ C) : ∃ n, Ok n ∧ w = natSet (row b n) := by
    obtain ⟨hw, n, hn, hnO, h1⟩ := ZFSet.mem_sep.mp hw
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨n, zfNat_mem_natSet.mp hnO, (hKr w hw n).mp h1⟩
  have hCm {n : ℕ} (hn : Ok n) : natSet (row b n) ∈ C := by
    have h1 := (mem_powersetIn hω).mpr ⟨hrow n, natSet_subset _⟩
    exact ZFSet.mem_sep.mpr ⟨h1, _, zfNat_mem_omega n, zfNat_mem_natSet.mpr hn,
      (hKr _ h1 n).mpr rfl⟩
  have hCT : C ⊆ T := fun w hw ↦ by
    obtain ⟨n, hn, rfl⟩ := hCi hw
    obtain ⟨B, hB, hBv⟩ := hgood n hn
    refine hT.upward hB (hrow n) (natSet_subset _) fun y hy ↦ ?_
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hy)
    refine zfNat_mem_natSet.mpr ?_
    rw [hbr]
    exact hBv m (zfNat_mem_natSet.mp hy)
  have hCc : IsCountableIn W C := CccPrecaliber.isCountableIn_of_cover
    (R := fun n w ↦ K (natSet b) w n) hω hC isCountableIn_omega (by zfdef [hK]) (fun n hn ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      refine CccPrecaliber.isCountableIn_of_finite
        (sep_mem_of_definable (by have := nat_mem (V := W) n; zfdef [hK]) hC)
        ((Set.finite_singleton (natSet (row b n))).subset fun w hw ↦ ?_)
      obtain ⟨hw, h1⟩ := ZFSet.mem_sep.mp hw
      exact (hKr w (ZFSet.mem_sep.mp hw).1 n).mp h1) fun w hw ↦ by
    obtain ⟨-, n, hn, -, h1⟩ := ZFSet.mem_sep.mp hw
    exact ⟨n, hn, h1⟩
  obtain ⟨B₀, hB₀, hB₀C⟩ := hT.pseudo hC hCT hCc
  -- from some number on the interpretations have the value `c` on `B₀`
  obtain ⟨S₀, rfl⟩ := exists_natSet (hT.subset hB₀)
  have hS₀ := ar_mem (hT.mem_model hB₀ : S₀ ∈ reals W)
  obtain ⟨φ, hφ, hφO⟩ := exists_fun hAr (R := fun n k : ℕ ↦ Ok n → ∀ m : ℕ, k ≤ m → m ∈ S₀ →
      val n m = c) (by
      have : Ar (reals W) fun p : ℕ × ℕ ↦ Ok p.1 → ∀ m : ℕ, p.2 ≤ m → m ∈ S₀ →
        M ((p.1, m), c) := by arith hAr [hOk, hS₀, hM]
      refine this.of_iff fun p ↦ ?_
      simp only [← hMv]) fun n ↦ by
    by_cases hn : Ok n
    · obtain ⟨k, hk, h1⟩ := hB₀C _ (hCm hn)
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      refine ⟨k + 1, fun _ m hm hmS ↦ ?_⟩
      have h2 := zfNat_mem_natSet.mp (h1 _ (zfNat_mem_natSet.mpr hmS)
        (zfNat_mem_iff.mpr (by omega)))
      rwa [hbr] at h2
    · exact ⟨0, fun h ↦ (hn h).elim⟩
  obtain ⟨d, hd, hdm, hdG⟩ := hread φ hφ
  obtain ⟨ε, hε, B, hB, hBj⟩ := exists_intervals_mem hT (generates_self hT) hd hdm
  obtain ⟨G, hGF, hG, hGm⟩ := hdG ε hε
  refine ⟨G, hGF.trans hF₁, hG, c, hc01, _, hT.inter hB hB₀, fun m hm H hH hHP ↦ ?_⟩
  obtain ⟨hmB, hmS⟩ := ZFSet.mem_inter.mp hm
  obtain ⟨j, h1, h2, h3⟩ := hBj m hmB
  obtain ⟨H', hH', hH'P, n, hn, hnm, h4⟩ := hGm m j h1 h2 h3 H hH hHP
  exact ⟨H', hH', hH'P, hφO n hn m hnm (zfNat_mem_natSet.mp hmS) ▸ h4⟩

end Decide

section CodePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {ι r Z : ZFSet.{u}}
  {U : ZFSet.{u} → Set ℕ}

/-- Without the catching property the coding poset has only one condition. -/
private theorem totallyProper_codePoset (h : IsGround V ι r U) (hVM : V ⊆ M.carrier)
    (hZ : Z ∈ M.carrier) (hc : ¬ Catching V M.carrier U) :
    RowHitting.TotallyProper M.carrier (codePoset h hVM hZ) :=
  totallyProper_of_subsingleton fun _ hp _ hq ↦
    ((mem_codePoset_of_not h hVM hZ hc).mp hp).trans ((mem_codePoset_of_not h hVM hZ hc).mp hq).symm

private theorem natSet_mono {F G : Set ℕ} : natSet.{u} F ⊆ natSet G ↔ F ⊆ G := by
  refine ⟨fun h n hn ↦ zfNat_mem_natSet.mp (h (zfNat_mem_natSet.mpr hn)), fun h y hy ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hy)
  exact zfNat_mem_natSet.mpr (h (zfNat_mem_natSet.mp hy))

/-- **The forcing which codes a set preserves P-points.** -/
theorem preservesPPoints_codePoset (h : IsGround V ι r U) (hVM : V ⊆ M.carrier)
    (hZ : Z ∈ M.carrier) : PreservesPPoints M (codePoset h hVM hZ) := by
  by_cases hc : Catching V M.carrier U
  swap
  · exact (totallyProper_codePoset h hVM hZ hc).preservesPPoints
  intro T hT H hH
  refine generates_of_decisions hT (fun D E hDE p hp ↦ ?_) hH
  have hP := isCodes_codePoset h hVM hZ hc
  have hPM := (codePoset h hVM hZ).P_mem
  have hle {F G : Set ℕ} : (codePoset h hVM hZ).Le (natSet F) (natSet G) ↔
      natSet F ∈ (codePoset h hVM hZ).P ∧ natSet G ∈ (codePoset h hVM hZ).P ∧ F ⊆ G := by
    rw [codePoset_le, natSet_mono]
  generalize codePoset h hVM hZ = Q at *
  have hDm := hDE.yes.mem
  have hEm := hDE.no.mem
  have h0 := nat_mem (V := M.carrier) 0
  have h1 := nat_mem (V := M.carrier) 1
  let R (s n a : ZFSet.{u}) : Prop := (ZFSet.pair s n ∈ D ∧ a = zfNat 1) ∨
    (ZFSet.pair s n ∈ E ∧ a = zfNat 0)
  obtain ⟨A, hAM, hA⟩ := exists_nameTable hPM (R := R) (by unfold R; zfdef)
  let Dc (F : Set ℕ) (_ m a : ℕ) : Prop := natSet F ∈ Q.P ∧ R (natSet F) (zfNat m) (zfNat a)
  have hD : DecidesName Q.P Dc := by
    refine ⟨fun {F G e m a} hF hFG ⟨hG, h⟩ ↦ ⟨hF, ?_⟩, fun {F e m a a'} ⟨_, h⟩ ⟨_, h'⟩ ↦ ?_,
      fun F hF e m ↦ ?_⟩
    · have h2 := hle.mpr ⟨hF, hG, hFG⟩
      exact h.imp (.imp_left (hDE.yes.mono h2)) (.imp_left (hDE.no.mono h2))
    · rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> rcases h' with ⟨h3, h4⟩ | ⟨h3, h4⟩
      · exact zfNat_injective (h2.trans h4.symm)
      · exact (hDE.disjoint h1 h3).elim
      · exact (hDE.disjoint h3 h1).elim
      · exact zfNat_injective (h2.trans h4.symm)
    · obtain ⟨q, hq, h2⟩ := hDE.dense hF (zfNat_mem_omega m)
      obtain ⟨F', rfl⟩ := exists_natSet (hP.omega q hq.mem_left)
      obtain ⟨hF', -, hs⟩ := hle.mp hq
      rcases h2 with h2 | h2
      · exact ⟨F', hs, hF', 1, hF', .inl ⟨h2, rfl⟩⟩
      · exact ⟨F', hs, hF', 0, hF', .inr ⟨h2, rfl⟩⟩
  obtain ⟨F, rfl⟩ := exists_natSet (hP.omega p hp)
  obtain ⟨G, hGF, hG, c, hc01, B, hB, hBc⟩ := exists_value_mem h hc hZ hPM hP hD hAM hA
    (fun ⟨_, h⟩ ↦ by
      rcases h with ⟨-, h⟩ | ⟨-, h⟩
      exacts [.inr (zfNat_injective h), .inl (zfNat_injective h)]) hT hp
  refine ⟨_, hle.mpr ⟨hG, hp, hGF⟩, B, hB, ?_⟩
  have key {i v : ZFSet.{u}} (hi : i ∈ B) (hv : Q.Le v (natSet G)) :
      ∃ w, Q.Le w v ∧ R w i (zfNat c) := by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (hT.subset hB hi)
    obtain ⟨H', rfl⟩ := exists_natSet (hP.omega v hv.mem_left)
    obtain ⟨hH', -, hs⟩ := hle.mp hv
    obtain ⟨H'', h2, h3, h4⟩ := hBc m hi H' hs hH'
    exact ⟨_, hle.mpr ⟨h3, hH', h2⟩, h4.2⟩
  have h01 : ¬ zfNat.{u} 0 = zfNat 1 := fun h ↦ zero_ne_one (zfNat_injective h)
  rcases hc01 with rfl | rfl
  · refine .inr fun i hi v hv ↦ (key hi hv).imp fun w hw ↦ ⟨hw.1, ?_⟩
    rcases hw.2 with ⟨-, h2⟩ | ⟨h2, -⟩
    exacts [(h01 h2).elim, h2]
  · refine .inl fun i hi v hv ↦ (key hi hv).imp fun w hw ↦ ⟨hw.1, ?_⟩
    rcases hw.2 with ⟨h2, -⟩ | ⟨-, h2⟩
    exacts [h2, (h01 h2.symm).elim]

/-- Names of functions below a relation with finite sections are guessed by small sets on a member
of the ultrafilter. -/
private theorem exists_slim_hit (h : IsGround V ι r U) (hVM : V ⊆ M.carrier) (hZ : Z ∈ M.carrier)
    (hc : Catching V M.carrier U) {L : Set ZFSet.{u}} [TransitiveModel L] {T : ZFSet.{u}}
    (hT : IsPPointIn L T) (hg : Generates M.carrier T) {c : ℕ → ℕ} {γ : ZFSet.{u}}
    (hγ : Width M.carrier c γ) (hcg : Grows c) {X p D F : ZFSet.{u}} (hF : F ∈ M.carrier)
    (hFin : ∀ n, (slice F n).Finite) (hD : PartitionForcing.Table (codePoset h hVM hZ) p X D)
    (hDF : ∀ s n x, ZFSet.pair s (ZFSet.pair n x) ∈ D → ZFSet.pair n x ∈ F)
    (hp : p ∈ (codePoset h hVM hZ).P) : ∃ q, (codePoset h hVM hZ).Le q p ∧
      ∃ S, Slim M.carrier X c S ∧ ∃ B ∈ T, ∀ n ∈ ZFSet.omega, n ∈ B →
        Hit (codePoset h hVM hZ) D q S n := by
  classical
  have hP := isCodes_codePoset h hVM hZ hc
  have hPM := (codePoset h hVM hZ).P_mem
  have hle {F G : Set ℕ} : (codePoset h hVM hZ).Le (natSet F) (natSet G) ↔
      natSet F ∈ (codePoset h hVM hZ).P ∧ natSet G ∈ (codePoset h hVM hZ).P ∧ F ⊆ G := by
    rw [codePoset_le, natSet_mono]
  generalize codePoset h hVM hZ = Q at *
  have hAr := arithClosed_reals (V := M.carrier)
  have hω := omega_mem (M := M.carrier)
  have hXM := hD.set
  have hDm := hD.mem
  have hγm := hγ.mem
  have hpM := trans hPM hp
  have h0 := nat_mem (V := M.carrier) 0
  -- number the members of the relation
  have hF' : ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ x ∈ X, z = ZFSet.pair n x) F ∈
    M.carrier := sep_mem_of_definable (by zfdef) hF
  obtain ⟨g, hgm, hgf, hinj⟩ := CccPrecaliber.isCountableIn_of_cover
    (R := fun n z ↦ ∃ y ∈ X, z = ZFSet.pair n y) hω hF' isCountableIn_omega (by zfdef)
      (fun n hn ↦ by
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        have hnV := nat_mem (V := M.carrier) n
        refine CccPrecaliber.isCountableIn_of_finite (sep_mem_of_definable (by zfdef) hF')
          (((hFin n).image (ZFSet.pair (zfNat n))).subset fun z hz ↦ ?_)
        obtain ⟨hzF, y, -, rfl⟩ := ZFSet.mem_sep.mp hz
        exact ⟨y, (ZFSet.mem_sep.mp hzF).1, rfl⟩) fun z hz ↦ by
      obtain ⟨-, n, hn, y, hy, rfl⟩ := ZFSet.mem_sep.mp hz
      exact ⟨n, hn, y, hy, rfl⟩
  have hgF := isFunction_of_isFunc hgf
  have hinj' {z z' a : ZFSet.{u}} (ha : ZFSet.pair z a ∈ g) (hb : ZFSet.pair z' a ∈ g) :
      z = z' :=
    hinj z (ZFSet.pair_mem_prod.mp (hgf.1 ha)).1 z' (ZFSet.pair_mem_prod.mp (hgf.1 hb)).1 a
      (ZFSet.pair_mem_prod.mp (hgf.1 ha)).2 ha hb
  have hgv {n x : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hx : x ∈ X) (hnx : ZFSet.pair n x ∈ F) :
      ∃ i : ℕ, ZFSet.pair (ZFSet.pair n x) (zfNat i) ∈ g := by
    have hz : ZFSet.pair n x ∈ ZFSet.sep
      (fun z ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ x ∈ X, z = ZFSet.pair n x) F :=
        ZFSet.mem_sep.mpr ⟨hnx, n, hn, x, hx, rfl⟩
    obtain ⟨i, hi⟩ := mem_omega_iff.mp (apply_mem_codomain hgf hz)
    exact ⟨i, hi ▸ pair_apply_mem hgF ((dom_eq_of_isFunc hgf).symm ▸ hz)⟩
  -- the name
  have hld := definable_le Q
  let R (s n a : ZFSet.{u}) : Prop := (Q.Le s p ∧ ∃ x ∈ X,
      ZFSet.pair (ZFSet.pair n x) a ∈ g ∧ ZFSet.pair s (ZFSet.pair n x) ∈ D) ∨
    ((∀ t ∈ Q.P, Q.Le t s → ¬ Q.Le t p) ∧ a = zfNat 0)
  obtain ⟨A, hAM, hA⟩ := exists_nameTable hPM (R := R) (by unfold R; zfdef [hld])
  let Dc (F : Set ℕ) (_ m a : ℕ) : Prop := natSet F ∈ Q.P ∧ R (natSet F) (zfNat m) (zfNat a)
  have hDc : DecidesName Q.P Dc := by
    refine ⟨fun {F G e m a} hF hFG ⟨hG, h⟩ ↦ ⟨hF, ?_⟩, fun {F e m a a'} ⟨hF, h⟩ ⟨_, h'⟩ ↦ ?_,
      fun F hF e m ↦ ?_⟩
    · have h2 := hle.mpr ⟨hF, hG, hFG⟩
      rcases h with ⟨h3, x, hx, h4, h5⟩ | ⟨h3, h4⟩
      · exact .inl ⟨h2.trans h3, x, hx, h4, hD.down _ _ _ _ h5 h2⟩
      · exact .inr ⟨fun t ht h5 ↦ h3 t ht (h5.trans h2), h4⟩
    · rcases h with ⟨h3, x, hx, h4, h5⟩ | ⟨h3, h4⟩ <;>
        rcases h' with ⟨h6, x', hx', h7, h8⟩ | ⟨h6, h7⟩
      · obtain rfl := hD.uniq _ _ _ _ h5 h8
        exact zfNat_injective (hgF.2 _ _ _ h4 h7)
      · exact (h6 _ hF (.refl hF) h3).elim
      · exact (h3 _ hF (.refl hF) h6).elim
      · exact zfNat_injective (h4.trans h7.symm)
    · by_cases h2 : ∃ t ∈ Q.P, Q.Le t (natSet F) ∧ Q.Le t p
      · obtain ⟨t, -, htF, htp⟩ := h2
        obtain ⟨t', ht', x, hx⟩ := hD.dense _ (zfNat_mem_omega m) t htp
        obtain ⟨F', rfl⟩ := exists_natSet (hP.omega t' ht'.mem_left)
        obtain ⟨hF'P, -, hs⟩ := hle.mp (ht'.trans htF)
        have hxX := (hD.sub _ _ _ hx).2.2
        obtain ⟨a, ha⟩ := hgv (zfNat_mem_omega m) hxX (hDF _ _ _ hx)
        exact ⟨F', hs, hF'P, a, hF'P, .inl ⟨ht'.trans htp, x, hxX, ha, hx⟩⟩
      · exact ⟨F, subset_rfl, hF, 0, hF, .inr ⟨fun t ht h3 h4 ↦ h2 ⟨t, ht, h3, h4⟩, rfl⟩⟩
  obtain ⟨F₀, rfl⟩ := exists_natSet (hP.omega p hp)
  obtain ⟨val, Ok, hval, -, -, hread⟩ := exists_interpretations h hc hZ hPM hP hDc hAM hA
    (D := {∅}) (c₀ := 0) (singleton_mem (empty_mem M.carrier))
    (fun B hB y hy ↦ by
      rw [ZFSet.mem_singleton.mp hB] at hy
      exact (ZFSet.notMem_empty _ hy).elim) hp (statesBelow_empty h hc hZ hPM hP hDc hAM hA 0)
  -- the interpretations are used slowly
  have hcA : Ar (reals M.carrier) fun p : ℕ × ℕ ↦ p.2 = c p.1 :=
    (ar_numbers (R := fun n k ↦ ZFSet.pair n k ∈ γ) (by zfdef)).of_iff fun p ↦
      ⟨fun h ↦ zfNat_injective (hγ.eq h), fun h ↦ h ▸ hγ.val _⟩
  obtain ⟨C, hC, hCc⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals M.carrier) Q ∧ ∀ i j, j = c i ↔ Q (i, j) :=
    ⟨_, hcA, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨φ, hφ, hφc⟩ := exists_fun hAr (R := fun i k : ℕ ↦ ∀ n : ℕ, k ≤ n → i < c n) (by
      have : Ar (reals M.carrier) fun p : ℕ × ℕ ↦ ∀ n : ℕ, p.2 ≤ n → ∃ k : ℕ, C (n, k) ∧
        p.1 < k := by arith hAr [hC]
      refine this.of_iff fun p ↦ ?_
      simp only [← hCc, exists_eq_left]) fun i ↦ hcg (i + 1)
  obtain ⟨d, hd, hdm, hdG⟩ := hread φ hφ
  obtain ⟨ε, hε, B, hB, hBj⟩ := exists_intervals_mem hT hg hd hdm
  obtain ⟨G, hGF, hG, hGm⟩ := hdG ε hε
  obtain ⟨O, hO, hOv⟩ := exists_numbers (W := M.carrier)
    (R := fun n a ↦ ∃ i, φ i ≤ n ∧ val i n = a) (by
      obtain ⟨M', hM', hMv⟩ : ∃ Q : (ℕ × ℕ) × ℕ → Prop, Ar (reals M.carrier) Q ∧ ∀ n m a,
        val n m = a ↔ Q ((n, m), a) := ⟨_, hval, fun _ _ _ ↦ Iff.rfl⟩
      obtain ⟨φ', hφ', hφe⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals M.carrier) Q ∧ ∀ i j,
        φ i = j ↔ Q (i, j) := ⟨_, hφ, fun _ _ ↦ Iff.rfl⟩
      have : Ar (reals M.carrier) fun p : ℕ × ℕ ↦ ∃ i : ℕ, (∃ k : ℕ, φ' (i, k) ∧ k ≤ p.1) ∧
        M' ((i, p.1), p.2) := by arith hAr [hM', hφ']
      refine this.of_iff fun p ↦ ?_
      simp only [← hMv, ← hφe, exists_eq_left'])
  let S := ZFSet.pairSep (fun n x ↦ ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair n a ∈ O ∧
    ZFSet.pair (ZFSet.pair n x) a ∈ g) ZFSet.omega X
  have hS : S ∈ M.carrier := pairSep_mem (by zfdef) hω hXM
  refine ⟨_, hle.mpr ⟨hG, hp, hGF⟩, S, ⟨hS, fun z hz ↦ ?_, fun n ↦ ?_⟩, B, hB,
    fun n hn hnB s hs ↦ ?_⟩
  · obtain ⟨n, hn, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hx⟩
  · have hsub : slice S n ⊆ (fun i ↦ if hi : ∃ x, ZFSet.pair (ZFSet.pair (zfNat n) x)
        (zfNat (val i n)) ∈ g then hi.choose else ∅) '' (Finset.range (c n) : Set ℕ) := by
      intro x hx
      obtain ⟨n', -, x', -, he, a, ha, haO, hag⟩ := ZFSet.mem_pairSep.mp hx
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
      obtain ⟨i, hi, rfl⟩ := (hOv _ _).mp haO
      refine ⟨i, by simpa using hφc i n hi, ?_⟩
      have hi' : ∃ x, ZFSet.pair (ZFSet.pair (zfNat n) x) (zfNat (val i n)) ∈ g := ⟨x, hag⟩
      simp only [dite_eq_left hi']
      exact (ZFSet.pair_inj.mp (hinj' hi'.choose_spec hag)).2
    refine (Set.encard_le_encard hsub).trans ((Set.encard_image_le _ _).trans ?_)
    rw [Set.encard_coe_eq_coe_finsetCard, Finset.card_range]
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨j, h1, h2, h3⟩ := hBj m hnB
    obtain ⟨H, rfl⟩ := exists_natSet (hP.omega s hs.mem_left)
    obtain ⟨hH, -, hHG⟩ := hle.mp hs
    obtain ⟨H', hH', hH'P, i, -, hi, -, h4⟩ := hGm m j h1 h2 h3 H hHG hH
    rcases h4 with ⟨-, x, hx, h5, h6⟩ | ⟨h5, -⟩
    · exact ⟨_, hle.mpr ⟨hH'P, hH, hH'⟩, x, h6, ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega m, x, hx,
        rfl, _, zfNat_mem_omega _, (hOv _ _).mpr ⟨i, hi, rfl⟩, h5⟩⟩
    · exact (h5 _ hH'P (.refl hH'P) (hle.mpr ⟨hH'P, hp, hH'.trans (hHG.trans hGF)⟩)).elim

/-- **The forcing which codes a set has the Laver property modulo P-points.** -/
theorem hasUltraLaverProperty_codePoset (h : IsGround V ι r U) (hVM : V ⊆ M.carrier)
    (hZ : Z ∈ M.carrier) : HasUltraLaverProperty M (codePoset h hVM hZ) := by
  by_cases hc : Catching V M.carrier U
  swap
  · exact (hasLaverProperty_of_totallyProper
      (totallyProper_codePoset h hVM hZ hc)).hasUltraLaverProperty
  intro L hL T hT H hH hgen c γ hγ hg _ X hXL F hF _ hFin f hf hfun hfF
  have hX := hL hXL
  have hcM := hγ.mono hL
  have hTM := hL hT.mem
  have hgM : Generates M.carrier T := fun Y hY ↦ hgen Y (subset_genericExtension _ hH.one_mem hY)
  have key := fun X p D F ↦ exists_slim_hit h hVM hZ hc hT hgM hcM hg (X := X) (p := p) (D := D)
    (F := F)
  generalize codePoset h hVM hZ = Q at *
  let B := ZFSet.pairSep (fun n a ↦ ∃ x ∈ X, a = ZFSet.pair Q.one x ∧ ZFSet.pair n x ∈ F)
    ZFSet.omega (ZFSet.prod Q.P X)
  have h1V := Q.one_mem
  have hB : B ∈ M.carrier := pairSep_mem (by zfdef) omega_mem (prod_mem Q.P_mem hX)
  have hBi {n v x} (h : ZFSet.pair n (ZFSet.pair v x) ∈ B) : ZFSet.pair n x ∈ F := by
    obtain ⟨_, -, _, -, heq, x', -, rfl, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, heq'⟩ := ZFSet.pair_inj.mp heq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq'
    exact h
  obtain ⟨p, hp, D, hD, hDB, hs⟩ := exists_boundedTable hH hX hB hf hfun fun n x hx ↦ by
    obtain ⟨hn, hx'⟩ := ZFSet.pair_mem_prod.mp (hfun.1 hx)
    exact ⟨Q.one, hH.one_mem, ZFSet.mem_pairSep.mpr ⟨_, hn, _,
      ZFSet.pair_mem_prod.mpr ⟨Q.one_mem_P, hx'⟩, rfl, x, hx', rfl, hfF hx⟩⟩
  have hh := hD.definable_hit
  have hsl := definable_slim hcM hX
  obtain ⟨q, hq, ⟨S, -, hS, B', hB', hhit⟩, -⟩ := hH.meets_definable_denseBelow hp
    (Q := fun q ↦ ∃ S ∈ M.carrier, Slim M.carrier X c S ∧ ∃ B ∈ T, ∀ n ∈ ZFSet.omega, n ∈ B →
      Hit Q D q S n)
    (by zfdef [hh, hsl]) (fun v hv hvp ↦ by
      obtain ⟨q, hq, S, hS, h⟩ := key X v D F hF hFin (hD.below hvp)
        (fun s n x hx ↦ by
          obtain ⟨v, -, hv, -⟩ := hDB s n x hx
          exact hBi hv) hv
      exact ⟨q, hq.mem_left, hq, S, hS.mem, hS, h⟩)
  have hSm := hS.mem
  have hB'M := trans hTM hB'
  let S' := ZFSet.pairSep (fun n x ↦ n ∈ B' → ZFSet.pair n x ∈ S) ZFSet.omega X
  refine ⟨S', ⟨pairSep_mem (by zfdef) omega_mem hX, fun z hz ↦ ?_, B', hB', fun n hn ↦ ?_⟩,
    fun z hz ↦ ?_⟩
  · obtain ⟨n, hn, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hx⟩
  · refine (Set.encard_le_encard fun x hx ↦ ?_).trans (hS.bound n)
    obtain ⟨n', -, x', -, he, h1⟩ := ZFSet.mem_pairSep.mp hx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h1 hn
  · obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hfun.1 hz)
    exact ZFSet.mem_pairSep.mpr ⟨n, hn, x, hx, rfl,
      fun hnB ↦ hD.captured hS.mem hH hfun hs hq (hhit n hn hnB) hz⟩

end CodePoset

end TopologyByExample.Forcing.RandomGuess
