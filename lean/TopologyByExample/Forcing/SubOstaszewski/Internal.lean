/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Constructible.Condensation
public import TopologyByExample.Forcing.Examples.NSVGammaNDefs
public import TopologyByExample.Forcing.Layer009
public import TopologyByExample.Theorems.SubOstaszewski.Stage
import TopologyByExample.Forcing.CohenSymmetry.Finite

/-!
# Dense systems of neighbourhoods in a transitive model

A set `T` in a transitive model of set theory codes a sequence of sets of ordinals for each
countable ordinal. The conditions for a system of neighbourhoods are the same in all transitive
models. Only the condition that every uncountable set is dense apart from an initial segment depends
on the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel NeighbourhoodSystem

/-- The point `b` belongs to the set with index `n` which `T` attaches to `a`. -/
@[expose] def Nb (T a n b : ZFSet.{u}) : Prop :=
  ∃ r ∈ ran T, ZFSet.pair a r ∈ T ∧ ZFSet.pair n b ∈ r

/-- The sets of ordinals coded by `T`. -/
@[expose] def sys (T : ZFSet.{u}) (a : Ordinal.{u}) (n : ℕ) : Set Ordinal.{u} :=
  {b | b = a ∨ Nb T a.toZFSet (zfNat n) b.toZFSet}

/-- The possible rows of a system. -/
@[expose] noncomputable def rows (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  powersetIn M (ZFSet.prod ZFSet.omega (aleph1In M))

/-- Every uncountable set of the model meets all sets attached to a point, for all points from some
index on. -/
@[expose] def IsDenseIn (M : Set ZFSet.{u}) [TransitiveModel M] (T : ZFSet.{u}) : Prop :=
  ∀ Y ∈ M, Y ⊆ aleph1In M → ¬ IsCountableIn M Y → ∃ c ∈ aleph1In M, ∀ a ∈ aleph1In M, c ∈ a →
    ∀ n ∈ ZFSet.omega.{u}, ∃ b ∈ Y, Nb T a n b

/-- The set `T` codes a dense system of neighbourhoods on `ω₁` in the model. -/
@[expose] def IsDenseSystemIn (M : Set ZFSet.{u}) [TransitiveModel M] (T : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc (aleph1In M) (rows M) T ∧ (∀ a ∈ aleph1In M, ∀ n ∈ ZFSet.omega.{u}, Nb T a n a) ∧
    IsSystem (sys T) ∧ IsDenseIn M T

/-- The model has a dense system of neighbourhoods on `ω₁`. -/
@[expose] def ExistsDenseSystemIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ T ∈ M, IsDenseSystemIn M T

/-! ### Definability -/

theorem delta0_nb (T a n b : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Nb (ρ T) (ρ a) (ρ n) (ρ b)) :=
  PureDelta0.bex_ran T ((PureDelta0.pair_mem (a + 1) 0 (T + 1)).and
    (PureDelta0.pair_mem (n + 1) (b + 1) 0))

/-- The set `s` consists of pairs of a member of `d` and a natural number. -/
@[expose] def Below (s d w : ZFSet.{u}) : Prop := ∀ p ∈ s, ∃ a ∈ d, ∃ k ∈ w, p = ZFSet.pair a k

/-- The point `x` belongs to one of the sets indexed by `s`. -/
@[expose] def Covered (r s d w x : ZFSet.{u}) : Prop :=
  ∃ a ∈ d, ∃ k ∈ w, ∃ p ∈ s, p = ZFSet.pair a k ∧ Nb r a k x

theorem delta0_below (s d w : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Below (ρ s) (ρ d) (ρ w)) :=
  PureDelta0.ball s (PureDelta0.bex (d + 1) (PureDelta0.bex (w + 2) (PureDelta0.isPair 1 0 2)))

theorem delta0_covered (r s d w x : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Covered (ρ r) (ρ s) (ρ d) (ρ w) (ρ x)) :=
  PureDelta0.bex d (PureDelta0.bex (w + 1) (PureDelta0.bex (s + 2)
    ((PureDelta0.isPair 2 1 0).and (delta0_nb (r + 3) 2 1 (x + 3)))))

/-- The requirements on the row `y` at `d`, where `r` is the sequence of earlier rows, `H` lists the
sets to be kept dense and `F` is the set of finite sets of indices. -/
@[expose] def StageIn (w κ H F d r y : ZFSet.{u}) : Prop :=
  (∀ n ∈ w, ZFSet.pair n d ∈ y) ∧
  (∀ n ∈ w, ∀ b ∈ κ, ZFSet.pair n b ∈ y → b ∈ d ∨ b = d) ∧
  (∀ m ∈ w, ∀ n ∈ w, m ∈ n → ∀ b ∈ κ, ZFSet.pair n b ∈ y → ZFSet.pair m b ∈ y) ∧
  (∀ b ∈ d, ∃ n ∈ w, ∀ x ∈ κ, ZFSet.pair n x ∈ y → ¬ Nb r b n x) ∧
  (∀ m ∈ w, ∀ n ∈ w, ∃ s ∈ F, Below s d w ∧
    ∀ x ∈ κ, (ZFSet.pair m x ∈ y ∧ ZFSet.pair n x ∉ y) ↔ Covered r s d w x) ∧
  (∀ b ∈ κ, ∀ h ∈ ran H, ZFSet.pair b h ∈ H → (b ∈ d ∨ b = d) →
    ∀ n ∈ w, ∃ x ∈ h, ZFSet.pair n x ∈ y) ∧
  ∀ b ∈ κ, ∀ h ∈ ran H, ZFSet.pair b h ∈ H → (b ∈ d ∨ b = d) → ∀ s ∈ F, Below s d w →
    ∃ x ∈ h, (∀ n ∈ w, ZFSet.pair n x ∉ y) ∧ ¬ Covered r s d w x

theorem delta0_stageIn : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    StageIn (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 0) (ρ 1) (ρ 2)) := by
  have h₁ := PureDelta0.ball.{u} 3 (PureDelta0.pair_mem 0 1 3)
  have h₂ := PureDelta0.ball.{u} 3 (PureDelta0.ball 5 ((PureDelta0.pair_mem 1 0 4).imp
    ((PureDelta0.mem 0 2).or (PureDelta0.eq 0 2))))
  have h₃ := PureDelta0.ball.{u} 3 (PureDelta0.ball 4 ((PureDelta0.mem 1 0).imp
    (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.pair_mem 2 0 5)))))
  have h₄ := PureDelta0.ball.{u} 0 (PureDelta0.bex 4 (PureDelta0.ball 6
    ((PureDelta0.pair_mem 1 0 5).imp (delta0_nb 4 2 1 0).not)))
  have h₅ := PureDelta0.ball.{u} 3 (PureDelta0.ball 4 (PureDelta0.bex 8 ((delta0_below 0 3 6).and
    (PureDelta0.ball 7 (((PureDelta0.pair_mem 3 0 6).and (PureDelta0.pair_mem 2 0 6).not).iff
      (delta0_covered 5 1 4 7 0))))))
  have h₆ := PureDelta0.ball.{u} 4 (PureDelta0.ball_ran 6 ((PureDelta0.pair_mem 1 0 7).imp
    (((PureDelta0.mem 1 2).or (PureDelta0.eq 1 2)).imp (PureDelta0.ball 5
      (PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 6))))))
  have h₇ := PureDelta0.ball.{u} 4 (PureDelta0.ball_ran 6 ((PureDelta0.pair_mem 1 0 7).imp
    (((PureDelta0.mem 1 2).or (PureDelta0.eq 1 2)).imp (PureDelta0.ball 8
      ((delta0_below 0 3 6).imp (PureDelta0.bex 1
        ((PureDelta0.ball 7 (PureDelta0.pair_mem 0 1 7).not).and
          (delta0_covered 5 1 4 7 0).not)))))))
  exact (h₁.and (h₂.and (h₃.and (h₄.and (h₅.and (h₆.and h₇)))))).of_iff fun _ ↦ Iff.rfl

theorem definable3_stageIn {M : Set ZFSet.{u}} [TransitiveModel M] {w κ H F : ZFSet.{u}}
    (hw : w ∈ M) (hκ : κ ∈ M) (hH : H ∈ M) (hF : F ∈ M) : Definable3 M (StageIn w κ H F) :=
  (delta0_stageIn.toDefinable3 (M := M) [w, κ, H, F] (by simp [hw, hκ, hH, hF])).of_iff
    fun _ _ ↦ Iff.rfl

/-! ### Translation to ordinals -/

/-- The sets of ordinals coded by a row. -/
@[expose] def rowOf (y : ZFSet.{u}) (n : ℕ) : Set Ordinal.{u} :=
  {b | ZFSet.pair (zfNat n) b.toZFSet ∈ y}

/-- The relation on ordinals and sets of ordinals coded by `H`. -/
@[expose] def listed (H : ZFSet.{u}) (b : Ordinal.{u}) (h : Set Ordinal.{u}) : Prop :=
  ∃ z, ZFSet.pair b.toZFSet z ∈ H ∧ h = {x | x.toZFSet ∈ z}

/-- Members of an ordinal are ordinals. -/
theorem exists_toZFSet_eq {o : Ordinal.{u}} {z : ZFSet.{u}} (hz : z ∈ o.toZFSet) :
    ∃ a < o, a.toZFSet = z := by
  have h := ((ZFSet.isOrdinal_toZFSet o).mem hz).toZFSet_rank_eq
  exact ⟨z.rank, Ordinal.toZFSet_mem_toZFSet_iff.mp (h.symm ▸ hz), h⟩

/-- A code whose rows are attached to the ordinals below `d` gives a system on all ordinals if the
conditions hold below `d`. The other points are isolated. -/
theorem isSystem_sys {r : ZFSet.{u}} {d : Ordinal.{u}} (hr : ∀ a n b, Nb r a n b → a ∈ d.toZFSet)
    (h : ∀ a < d, IsRow (sys r) a) : IsSystem (sys r) := by
  have hs {a : Ordinal.{u}} (ha : d ≤ a) (n : ℕ) : sys r a n = {a} := by
    ext b
    refine or_iff_left fun hb ↦ ha.not_gt ?_
    exact Ordinal.toZFSet_mem_toZFSet_iff.mp (hr _ _ _ hb)
  intro a
  rcases lt_or_ge a d with ha | ha
  · exact h a ha
  refine ⟨fun n ↦ Or.inl rfl, fun {n b} hb ↦ ?_, fun {m n} _ ↦ by rw [hs ha, hs ha],
    fun {b} hba ↦ ⟨0, ?_⟩, fun m n ↦ ⟨∅, by simp, by simp [hs ha]⟩⟩
  · rw [hs ha] at hb
    exact (show b = a from hb).le
  rw [hs ha, Set.disjoint_singleton_left]
  intro hab
  rcases lt_or_ge b d with hbd | hbd
  · exact ((h b hbd).le hab).not_gt hba
  · rw [hs hbd] at hab
    exact hba.ne (show a = b from hab).symm

private theorem mem_or_eq {b d : Ordinal.{u}} :
    b.toZFSet ∈ d.toZFSet ∨ b.toZFSet = d.toZFSet ↔ b ≤ d := by
  rw [Ordinal.toZFSet_mem_toZFSet_iff, Ordinal.toZFSet_injective.eq_iff, le_iff_lt_or_eq]

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The code of a finite set of indices. -/
private theorem exists_code {o d : Ordinal.{u}} (ho : o.toZFSet ∈ M) (hd : d ≤ o)
    (s : Finset (Ordinal.{u} × ℕ)) (hs : ∀ p ∈ s, p.1 < d) :
    ∃ z ∈ nsvFinSubsetsIn M (ZFSet.prod o.toZFSet ZFSet.omega), Below z d.toZFSet ZFSet.omega ∧
      ∀ (a : Ordinal.{u}) (k : ℕ), ZFSet.pair a.toZFSet (zfNat k) ∈ z ↔ (a, k) ∈ s := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hm {p : Ordinal.{u} × ℕ} (hp : p ∈ s) :
      p.1.toZFSet ∈ d.toZFSet ∧ p.1.toZFSet ∈ o.toZFSet :=
    ⟨Ordinal.toZFSet_mem_toZFSet_iff.mpr (hs p hp),
      Ordinal.toZFSet_mem_toZFSet_iff.mpr ((hs p hp).trans_le hd)⟩
  obtain ⟨z, hz, hzf, hzm⟩ := CohenSymmetry.realise_finite (M := M)
    (s := (fun p : Ordinal.{u} × ℕ ↦ ZFSet.pair p.1.toZFSet (zfNat p.2)) '' s)
    (s.finite_toSet.image _) (by
      rintro _ ⟨p, hp, rfl⟩
      exact pair_mem (trans ho (hm hp).2) (trans hw (zfNat_mem_omega _)))
  refine ⟨z, (mem_nsvFinSubsetsIn (prod_mem ho hw)).mpr ⟨hz, fun p hp ↦ ?_, hzf⟩,
    fun p hp ↦ ?_, fun a k ↦ (hzm _).trans ⟨?_, fun h ↦ ⟨_, h, rfl⟩⟩⟩
  · obtain ⟨q, hq, rfl⟩ := (hzm _).mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨(hm hq).2, zfNat_mem_omega _⟩
  · obtain ⟨q, hq, rfl⟩ := (hzm _).mp hp
    exact ⟨_, (hm hq).1, _, zfNat_mem_omega _, rfl⟩
  · rintro ⟨p, hp, he⟩
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp he
    exact (Prod.ext (Ordinal.toZFSet_injective h₁) (zfNat_injective h₂) : p = (a, k)) ▸ hp

/-- The finite set of indices coded by a set. -/
private theorem exists_decode {A z : ZFSet.{u}} (hA : A ∈ M) (hz : z ∈ nsvFinSubsetsIn M A) :
    ∃ s : Finset (Ordinal.{u} × ℕ), ∀ (a : Ordinal.{u}) (k : ℕ),
      ZFSet.pair a.toZFSet (zfNat k) ∈ z ↔ (a, k) ∈ s := by
  have hf := CohenSymmetry.finite_out ((mem_nsvFinSubsetsIn hA).mp hz).2.2
  have hf' : Set.Finite {p : Ordinal.{u} × ℕ | ZFSet.pair p.1.toZFSet (zfNat p.2) ∈ z} := by
    refine Set.Finite.preimage (f := fun p : Ordinal.{u} × ℕ ↦
      ZFSet.pair p.1.toZFSet (zfNat p.2)) (fun p _ q _ he ↦ ?_) hf
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp he
    exact Prod.ext (Ordinal.toZFSet_injective h₁) (zfNat_injective h₂)
  exact ⟨hf'.toFinset, fun a k ↦ by simp⟩

private theorem covered_iff {r z : ZFSet.{u}} {d x : Ordinal.{u}} {s : Finset (Ordinal.{u} × ℕ)}
    (hs : ∀ (a : Ordinal.{u}) (k : ℕ), ZFSet.pair a.toZFSet (zfNat k) ∈ z ↔ (a, k) ∈ s) :
    Covered r z d.toZFSet ZFSet.omega x.toZFSet ↔
      ∃ p ∈ s, p.1 < d ∧ Nb r p.1.toZFSet (zfNat p.2) x.toZFSet := by
  constructor
  · rintro ⟨a, ha, k, hk, p, hp, rfl, h⟩
    obtain ⟨a, had, rfl⟩ := exists_toZFSet_eq ha
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨(a, k), (hs a k).mp hp, had, h⟩
  · rintro ⟨p, hp, hd, h⟩
    exact ⟨_, Ordinal.toZFSet_mem_toZFSet_iff.mpr hd, _, zfNat_mem_omega _, _,
      (hs _ _).mpr hp, rfl, h⟩

variable {o d : Ordinal.{u}} {H r y : ZFSet.{u}}

/-- The internal requirements on a row are those on the sets of ordinals which it codes. -/
theorem stageIn_iff (ho : o.toZFSet ∈ M) (hd : d < o)
    (hH : ∀ b z, ZFSet.pair b z ∈ H → b ∈ o.toZFSet ∧ z ⊆ o.toZFSet)
    (hy : y ⊆ ZFSet.prod ZFSet.omega o.toZFSet)
    (hr : ∀ a n b, Nb r a n b → b ∈ o.toZFSet)
    (hrr : ∀ a < d, ∀ n : ℕ, Nb r a.toZFSet (zfNat n) a.toZFSet) :
    StageIn ZFSet.omega o.toZFSet H (nsvFinSubsetsIn M (ZFSet.prod o.toZFSet ZFSet.omega))
      d.toZFSet r y ↔ IsStage (sys r) (listed H) d (rowOf y) := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hyo {n : ℕ} {b : Ordinal.{u}} (h : b ∈ rowOf y n) : b.toZFSet ∈ o.toZFSet :=
    (ZFSet.pair_mem_prod.mp (hy h)).2
  have hnb {a : Ordinal.{u}} (ha : a < d) {n : ℕ} {b : Ordinal.{u}} :
      b ∈ sys r a n ↔ Nb r a.toZFSet (zfNat n) b.toZFSet :=
    ⟨fun h ↦ h.elim (fun h ↦ h ▸ hrr a ha n) id, Or.inr⟩
  have hcov {z : ZFSet.{u}} {x : Ordinal.{u}} {s : Finset (Ordinal.{u} × ℕ)}
      (hs : ∀ (a : Ordinal.{u}) (k : ℕ), ZFSet.pair a.toZFSet (zfNat k) ∈ z ↔ (a, k) ∈ s)
      (hsd : ∀ p ∈ s, p.1 < d) :
      Covered r z d.toZFSet ZFSet.omega x.toZFSet ↔ ∃ p ∈ s, x ∈ sys r p.1 p.2 :=
    (covered_iff hs).trans (exists_congr fun p ↦ and_congr_right fun hp ↦
      (and_iff_right (hsd p hp)).trans (hnb (hsd p hp)).symm)
  constructor
  · rintro ⟨h₁, h₂, h₃, h₄, h₅, h₆, h₇⟩
    refine ⟨fun n ↦ h₁ _ (zfNat_mem_omega n), fun {n b} hb ↦ mem_or_eq.mp
      (h₂ _ (zfNat_mem_omega n) _ (hyo hb) hb), fun {m n} hmn b hb ↦ ?_, fun {b} hb ↦ ?_,
      fun m n ↦ ?_, ?_, ?_⟩
    · rcases hmn.eq_or_lt with rfl | hlt
      · exact hb
      exact h₃ _ (zfNat_mem_omega m) _ (zfNat_mem_omega n) (zfNat_mem_iff.mpr hlt) _ (hyo hb) hb
    · obtain ⟨n, hn, h⟩ := h₄ _ (Ordinal.toZFSet_mem_toZFSet_iff.mpr hb)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨n, Set.disjoint_left.mpr fun x hx hxb ↦ h _ (hyo hx) hx ((hnb hb).mp hxb)⟩
    · obtain ⟨z, hz, hzd, h⟩ := h₅ _ (zfNat_mem_omega m) _ (zfNat_mem_omega n)
      obtain ⟨s, hs⟩ := exists_decode (prod_mem ho hw) hz
      have hsd : ∀ p ∈ s, p.1 < d := fun p hp ↦ by
        obtain ⟨a, ha, k, -, he⟩ := hzd _ ((hs p.1 p.2).mpr hp)
        exact Ordinal.toZFSet_mem_toZFSet_iff.mp ((ZFSet.pair_inj.mp he).1 ▸ ha)
      refine ⟨s, hsd, Set.ext fun x ↦ ?_⟩
      rw [Set.mem_iUnion₂]
      simp only [exists_prop]
      rw [← hcov hs hsd]
      constructor
      · intro hx
        exact (h _ (hyo hx.1)).mp hx
      · intro hx
        have hxo : x.toZFSet ∈ o.toZFSet := by
          obtain ⟨a, -, k, -, p, -, -, hx⟩ := hx
          exact hr _ _ _ hx
        exact (h _ hxo).mpr hx
    · rintro b h ⟨z, hz, rfl⟩ hb n
      obtain ⟨x, hx, hxy⟩ := h₆ _ (hH _ _ hz).1 z (mem_ran.mpr ⟨_, hz⟩) hz (mem_or_eq.mpr hb) _
        (zfNat_mem_omega n)
      obtain ⟨x, -, rfl⟩ := exists_toZFSet_eq ((hH _ _ hz).2 hx)
      exact ⟨x, hxy, hx⟩
    · rintro b h ⟨z, hz, rfl⟩ hb s hsd
      obtain ⟨t, ht, htd, hts⟩ := exists_code ho hd.le s hsd
      obtain ⟨x, hx, hxy, hxt⟩ := h₇ _ (hH _ _ hz).1 z (mem_ran.mpr ⟨_, hz⟩) hz (mem_or_eq.mpr hb)
        t ht htd
      obtain ⟨x, -, rfl⟩ := exists_toZFSet_eq ((hH _ _ hz).2 hx)
      rw [hcov hts hsd] at hxt
      push Not at hxt
      exact ⟨x, hx, hxy _ (zfNat_mem_omega 0), hxt⟩
  · intro h
    refine ⟨fun n hn ↦ ?_, fun n hn b hb hby ↦ ?_, fun m hm n hn hmn b hb hby ↦ ?_,
      fun b hb ↦ ?_, fun m hm n hn ↦ ?_, fun b hb z _ hz hbd n hn ↦ ?_,
      fun b hb z _ hz hbd t ht htd ↦ ?_⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact h.mem n
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨b, -, rfl⟩ := exists_toZFSet_eq hb
      exact mem_or_eq.mpr (h.le hby)
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨b, -, rfl⟩ := exists_toZFSet_eq hb
      exact h.anti (zfNat_mem_iff.mp hmn).le hby
    · obtain ⟨b, hbd, rfl⟩ := exists_toZFSet_eq hb
      obtain ⟨n, hn⟩ := h.disjoint hbd
      refine ⟨_, zfNat_mem_omega n, fun x hx hxy hxb ↦ ?_⟩
      obtain ⟨x, -, rfl⟩ := exists_toZFSet_eq hx
      exact Set.disjoint_left.mp hn hxy ((hnb hbd).mpr hxb)
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨s, hsd, hs⟩ := h.sdiff m n
      obtain ⟨t, ht, htd, hts⟩ := exists_code ho hd.le s hsd
      refine ⟨t, ht, htd, fun x hx ↦ ?_⟩
      obtain ⟨x, -, rfl⟩ := exists_toZFSet_eq hx
      rw [hcov hts hsd]
      have := Set.ext_iff.mp hs x
      rw [Set.mem_iUnion₂] at this
      simp only [exists_prop] at this
      exact this
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨b, -, rfl⟩ := exists_toZFSet_eq hb
      obtain ⟨x, hx, hxz⟩ := h.meets ⟨z, hz, rfl⟩ (mem_or_eq.mp hbd) n
      exact ⟨_, hxz, hx⟩
    · obtain ⟨b, -, rfl⟩ := exists_toZFSet_eq hb
      obtain ⟨s, hs⟩ := exists_decode (prod_mem ho hw) ht
      have hsd : ∀ p ∈ s, p.1 < d := fun p hp ↦ by
        obtain ⟨a, ha, k, -, he⟩ := htd _ ((hs p.1 p.2).mpr hp)
        exact Ordinal.toZFSet_mem_toZFSet_iff.mp ((ZFSet.pair_inj.mp he).1 ▸ ha)
      obtain ⟨x, hx, hx0, hxs⟩ := h.avoids ⟨z, hz, rfl⟩ (mem_or_eq.mp hbd) s hsd
      refine ⟨x.toZFSet, hx, fun n hn hxn ↦ ?_, fun hc ↦ ?_⟩
      · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        exact hx0 (h.anti (Nat.zero_le n) hxn)
      · obtain ⟨p, hp, hxp⟩ := (hcov hs hsd).mp hc
        exact hxs p hp hxp

/-- In a code of a sequence of rows, the sets attached to a point are the entries of its row. -/
theorem nb_iff {A B T a n b : ZFSet.{u}} (hT : ZFSet.IsFunc A B T) :
    Nb T a n b ↔ a ∈ A ∧ ZFSet.pair n b ∈ apply T a := by
  constructor
  · rintro ⟨r, -, har, h⟩
    exact ⟨(ZFSet.pair_mem_prod.mp (hT.1 har)).1,
      (apply_eq_of_mem (isFunction_of_isFunc hT) har).symm ▸ h⟩
  · rintro ⟨ha, h⟩
    have := pair_apply_mem (isFunction_of_isFunc hT) ((dom_eq_of_isFunc hT).symm ▸ ha)
    exact ⟨_, mem_ran.mpr ⟨_, this⟩, this, h⟩

end TopologyByExample.Forcing.SubOstaszewski
