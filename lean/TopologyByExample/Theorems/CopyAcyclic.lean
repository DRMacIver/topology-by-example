/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CopyHomotopy
public import TopologyByExample.Theorems.CopyLifts

/-!
# Acyclicity by adjoining commuting copies

Restrict a cycle to a finitely generated subgroup. Compare its inclusion and
diagonal maps after taking coinvariants by a commuting copy of the whole group.
The residual cycle can be projected to that copy, where the two contributions
cancel. This uses the vanishing in lower degrees on the copy, without needing a
product formula for homology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.Copies

open CWComplexes.CyclicChains

universe u

variable {G : Type u} [Group G] (A : ℕ → Type u) [∀ n, MulAction G (A n)]
  [∀ n, IsCancelSMul G (A n)] (d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ))
  (dd : ∀ n z, d n (d (n + 1) z) = 0)
  (de : ∀ n (g : G) z, d n (translate g z) = translate g (d n z))
  (h0 : ∀ z, z ∈ LinearMap.range (d 0) ↔ augmentation (A 0) z = 0)
  (hp : ∀ n z, d n z = 0 → z ∈ LinearMap.range (d (n + 1)))

private def negligible (L : Type u) [Group L] [∀ n, MulAction L (A n)] (n : ℕ) :=
  rels (⊤ : Subgroup L) (A (n + 1)) ⊔ LinearMap.range (d (n + 1))

include dd de h0 hp in
/-- Two lifts of the same twist agree on cycles up to boundaries and
relations of any subgroup containing the image of the twist. -/
public theorem compare_mod (H L : Subgroup G) (t : H →* G) (ht : ∀ h, t h ∈ L)
    (f g : ChainMap A d)
    (hf : ∀ m (h : H) z, f.app m (translate (h : G) z) = translate (t h) (f.app m z))
    (hg : ∀ m (h : H) z, g.app m (translate (h : G) z) = translate (t h) (g.app m z))
    (n : ℕ) (z : A (n + 1) →₀ ℤ) (hz : d n z ∈ rels H (A n)) :
    f.app (n + 1) z - g.app (n + 1) z ∈ rels L (A (n + 1)) ⊔ LinearMap.range (d (n + 1)) := by
  have exact_bot (m : ℕ) : Fills A d (⊥ : Subgroup G) m := by
    intro y hy
    obtain ⟨v, rfl⟩ := hp m y (rels_bot hy)
    exact ⟨v, by simp⟩
  obtain ⟨P, he, hP⟩ := homotopy A d dd de h0 H ⊥ t
    (by simp) f g (by intros; rw [hf, sub_self]; exact zero_mem _)
    (by intros; rw [hg, sub_self]; exact zero_mem _) n (fun m _ ↦ exact_bot m)
  have hrel := map_relations H L t ht P he hz
  exact Submodule.mem_sup.mpr ⟨_, hrel, _, hp n _ (rels_bot (hP z)), add_sub_cancel _ _⟩

private theorem invariant_zero {S T : Type*} [MulAction G S] (H : Subgroup G)
    (f : (S →₀ ℤ) →ₗ[ℤ] (T →₀ ℤ)) (he : ∀ h ∈ H, ∀ z, f (translate h z) = f z)
    {z : S →₀ ℤ} (hz : z ∈ rels H S) : f z = 0 := by
  suffices rels H S ≤ LinearMap.ker f from this hz
  apply Submodule.span_le.mpr
  rintro _ ⟨h, hh, y, rfl⟩
  change f (diff h y) = 0
  simp only [diff, LinearMap.sub_apply, LinearMap.id_apply, map_sub, he h hh, sub_self]

include dd de h0 hp in
private theorem cancel (H : Subgroup G) (φ : G →* G) (u : G)
    (hc : ∀ h ∈ H, ∀ g : G, Commute h (φ g))
    (hu : ∀ h ∈ H, u * φ h = h * φ h * u)
    (F R : ChainMap A d)
    (hF : ∀ m (h : H) z, F.app m (translate (h : G) z) = translate (φ h) (F.app m z))
    (hH : ∀ m h, h ∈ H → ∀ z, R.app m (translate h z) = R.app m z)
    (hK : ∀ m k, k ∈ φ.range → ∀ z, R.app m (translate k z) = translate k (R.app m z))
    (n : ℕ) (ih : ∀ m < n, Fills A d φ.range m)
    (z : A (n + 1) →₀ ℤ) (hz : d n z ∈ rels H (A n)) :
    z ∈ negligible A d G n := by
  let I := identity A d
  let B := F.shift u de
  have diag (m) (h : H) (v) :
      B.app m (translate (h : G) v) = translate (h : G) (translate (φ h) (B.app m v)) := by
    simp only [B, ChainMap.shift, LinearMap.comp_apply, hF, ← translate_mul, hu h h.property,
      mul_assoc]
  have comm (h : H) (k : G) (hk : k ∈ φ.range) : Commute (h : G) k := by
    obtain ⟨g, rfl⟩ := hk
    exact hc h h.property g
  have hb (m) (h : H) (v) :
      B.app m (translate (h : G) v) - translate (h : G) (B.app m v) ∈ rels φ.range (A m) := by
    rw [diag, ← translate_mul, (hc h h.property h).eq, translate_mul]
    exact diff_mem_rels (show φ h ∈ φ.range from ⟨h, rfl⟩) _
  obtain ⟨P, he, hP⟩ := homotopy A d dd de h0 H φ.range H.subtype comm I B
    (fun _ _ _ ↦ by simp [I, identity]) hb n ih
  let y := z - B.app (n + 1) z - P (d n z)
  have hy : d n y ∈ rels φ.range (A n) := hP z
  -- The error is detected by the projection onto the second factor.
  have h₁ : y - R.app (n + 1) y ∈ negligible A d G n :=
    compare_mod A d dd de h0 hp φ.range ⊤ φ.range.subtype (fun _ ↦ trivial) I R (fun _ _ _ ↦ rfl)
      (fun m k ↦ hK m k k.property) n y hy
  have h₂ : R.app (n + 1) (B.app (n + 1) z) - F.app (n + 1) z ∈ negligible A d G n := by
    apply compare_mod A d dd de h0 hp H ⊤ (φ.comp H.subtype) (fun _ ↦ trivial)
      (R.comp B) F _ hF n z hz
    intro m h v
    simp only [ChainMap.comp, LinearMap.comp_apply, diag, hH m h h.property,
      hK m (φ h) ⟨h, rfl⟩, MonoidHom.comp_apply, Subgroup.subtype_apply]
  have h₃ : R.app (n + 1) z ∈ negligible A d G n := by
    apply (le_sup_right : LinearMap.range (d (n + 1)) ≤ negligible A d G n)
    apply hp
    rw [R.comm]
    exact invariant_zero H _ (hH n) hz
  have h₄ : R.app (n + 1) (P (d n z)) = 0 := by
    apply invariant_zero H ((R.app (n + 1)).comp P) _ hz
    intro h hh v
    simp only [LinearMap.comp_apply, he ⟨h, hh⟩, Subgroup.subtype_apply, hH _ h hh]
  have le : rels (⊤ : Subgroup G) (A (n + 1)) ≤ negligible A d G n := le_sup_left
  have h₅ : B.app (n + 1) z - F.app (n + 1) z ∈ negligible A d G n :=
    le (diff_mem_rels (show u ∈ (⊤ : Subgroup G) from trivial) (F.app (n + 1) z))
  have h₆ : P (d n z) ∈ negligible A d G n :=
    le (map_relations H ⊤ H.subtype (fun _ ↦ trivial) _ he hz)
  have h := add_mem (add_mem (add_mem (sub_mem h₁ h₂) h₃) h₅) h₆
  unfold y at h
  rw [map_sub, map_sub, h₄] at h
  convert h using 1
  abel

include dd de h0 hp in
/-- The coinvariants of any augmented free resolution for a group with
commuting copies are exact in every positive degree. -/
public theorem fills (copies : HasCopies G) (n : ℕ) : Fills A d (⊤ : Subgroup G) n := by
  induction n using Nat.strong_induction_on generalizing A with
  | ind n ih =>
  intro z hz
  obtain ⟨H, hfg, hrel⟩ := rels_fg hz
  obtain ⟨φ, u, inj, hc, hd, hu⟩ := copies H hfg
  obtain ⟨F, hF⟩ := lift A d dd de h0 hp H (φ.comp H.subtype)
  have comm (h : G) (hh : h ∈ H) (k : G) (hk : k ∈ φ.range) : Commute h k := by
    obtain ⟨g, rfl⟩ := hk
    exact hc h hh g
  obtain ⟨R, hH, hK⟩ := retract A d dd de h0 hp H φ.range comm hd
  have smaller (m : ℕ) (hm : m < n) : Fills A d φ.range m := by
    have free (i : ℕ) (a : A i) (g k : G) (h : φ g • a = φ k • a) : g = k :=
      inj (IsCancelSMul.right_cancel _ _ a h)
    unfold Fills
    rw [← rels_range (S := A m) φ, ← rels_range (S := A (m + 1)) φ]
    let act : ∀ i, MulAction G (A i) := fun _ ↦ MulAction.compHom _ φ
    let : ∀ i, IsCancelSMul G (A i) := fun i ↦ ⟨fun g k a ↦ free i a g k⟩
    exact ih m hm A d dd (fun i g ↦ de i (φ g)) h0 hp
  have he := cancel A d dd de h0 hp H φ u hc hu F R hF hH hK n smaller z hrel
  obtain ⟨v, hv, _, ⟨w, rfl⟩, rfl⟩ := Submodule.mem_sup.mp he
  exact ⟨w, by rwa [add_sub_cancel_right]⟩

end TopologyByExample.Copies
