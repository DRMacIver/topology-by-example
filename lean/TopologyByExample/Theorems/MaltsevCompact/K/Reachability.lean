/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.ScalarCharacter
public import TopologyByExample.Theorems.MaltsevCompact.K.UnitaryTower

/-!
# Composing towers for central scalar actions

Fix one generator of a finite cyclic group. Call a central element
reachable when it acts as this generator on a space over every given
base after passing to a map preserving the prescribed relative groups.
Tower composition and inversion make these elements a subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {H : Type} [TopologicalSpace H] [Group H]

/-- Central elements that can be realized equivariantly on a tower. -/
def Reaches (s : G) (c : H) : Prop :=
  (∀ x, c * x = x * c) ∧ ∀ (T : Test G) (X : Base G),
    ∃ (Y : Base G) (f : Base.Map Y X), T.Preserves f ∧
      ∃ p : Y → H, Continuous p ∧ ∀ y, p (Y.act s y) = c * p y

namespace Reaches

variable {s : G} {c d : H}

theorem one (s : G) : Reaches s (1 : H) := by
  refine ⟨fun x ↦ by simp, fun T X ↦ ⟨X, Base.ident X, T.identity X,
    fun _ ↦ 1, continuous_const, fun _ ↦ (one_mul _).symm⟩⟩

theorem mul [IsTopologicalGroup H] (hc : Reaches s c) (hd : Reaches s d) :
    Reaches s (c * d) := by
  refine ⟨fun x ↦ ?_, fun T X ↦ ?_⟩
  · rw [mul_assoc,hd.1,← mul_assoc,hc.1,mul_assoc]
  obtain ⟨Y, f, hf, p, hp, ep⟩ := hc.2 T X
  obtain ⟨Z, g, hg, q, hq, eq⟩ := hd.2 T Y
  refine ⟨Z, f.comp g, hf.comp hg, fun z ↦ p (g z) * q z,
    (hp.comp g.cont).mul hq, fun z ↦ ?_⟩
  dsimp only
  rw [g.equiv, ep, eq, mul_assoc, ← mul_assoc (p _), ← hd.1, mul_assoc, mul_assoc]

theorem inv [IsTopologicalGroup H] (hc : Reaches s c) : Reaches s c⁻¹ := by
  have he (x) : c⁻¹ * x = x * c⁻¹ := (Commute.inv_left (show Commute c x from hc.1 x))
  refine ⟨he, fun T X ↦ ?_⟩
  obtain ⟨Y, f, hf, p, hp, ep⟩ := hc.2 T X
  refine ⟨Y, f, hf, fun y ↦ (p y)⁻¹, hp.inv, fun y ↦ ?_⟩
  dsimp only
  rw [ep, mul_inv_rev, he]

theorem special {n : ℕ} (hn : 0 < n) {z : Circle} (hz : z ^ n = 1)
    (b : SU n →* H) (hb : Continuous b) (h : ∀ x, c * x = x * c)
    (he : b (SU.scalar z hz) = c) {r : ℕ} (hr : z ^ (7 ^ r) = 1) :
    Reaches (Cyc.gen (7 ^ r)) c := by
  obtain ⟨χ, hχ⟩ := Cyc.character hr
  obtain ⟨k, _, hk⟩ := (Nat.dvd_prime_pow (by decide : Nat.Prime 7)).mp
    (orderOf_dvd_of_pow_eq_one hr)
  have ho : ScalarOrder χ n := ⟨k, hk ▸ orderOf_dvd_of_pow_eq_one hz,
    Cyc.char_power hχ (hk ▸ pow_orderOf_eq_one z)⟩
  refine ⟨h,fun T X ↦ ?_⟩
  obtain ⟨Y, f, hf, A, hA, eA⟩ := T.special X ho hn
  refine ⟨Y, f, hf, b ∘ A, hb.comp hA, fun y ↦ ?_⟩
  have es : SU.scalar (χ (Cyc.gen (7 ^ r))) (ho.pow_eq_one _) = SU.scalar z hz := by
    apply Subtype.ext
    change (χ _ : ℂ) • (1 : Matrix (Fin n) (Fin n) ℂ) = (z : ℂ) • 1
    rw [hχ]
  rw [comp_apply, eA, es, map_mul, he, comp_apply]

end Reaches

/-- Subgroup of elements reached by all sufficiently long cyclic towers. -/
def reachable (H : Type) [TopologicalSpace H] [Group H] [IsTopologicalGroup H] : Subgroup H where
  carrier := {c | ∀ᶠ r : ℕ in atTop, Reaches (Cyc.gen (7 ^ r)) c}
  one_mem' := Eventually.of_forall fun _ ↦ Reaches.one _
  mul_mem' := fun hc hd ↦ (Eventually.and hc hd).mono fun _ h ↦ h.1.mul h.2
  inv_mem' := fun hc ↦ Eventually.mono hc fun _ h ↦ h.inv

/-- A central scalar image of seven-power order lies in the reachable subgroup. -/
theorem scalar_reachable [IsTopologicalGroup H] {n : ℕ} (hn : 0 < n)
    {z : Circle} (hz : z ^ n = 1) (b : SU n →* H) (hb : Continuous b)
    {c : H} (h : ∀ x, c * x = x * c) (he : b (SU.scalar z hz) = c)
    {r : ℕ} (hr : z ^ (7 ^ r) = 1) : c ∈ reachable H := by
  refine (eventually_ge_atTop r).mono fun k hk ↦ Reaches.special hn hz b hb h he ?_
  obtain ⟨m,hm⟩ := pow_dvd_pow 7 hk
  rw [hm,pow_mul,hr,one_pow]

end TopologyByExample.MaltsevCompact.K
