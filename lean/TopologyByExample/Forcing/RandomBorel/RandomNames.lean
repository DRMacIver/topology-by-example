/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomBorel.RandomHits
import TopologyByExample.Forcing.Boolean.Joint.Names
import TopologyByExample.Forcing.FiniteNorm.Decide
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.RandomSouslin.QSet
import TopologyByExample.Forcing.RandomSouslin.Random
import TopologyByExample.Forcing.RandomBorel.RandomTable
import TopologyByExample.Forcing.RandomBorel.RandomOpen
import TopologyByExample.Forcing.RandomBorel.RandomTypes
import TopologyByExample.Forcing.LindelofCones.Syntax

/-!
# Tables for families of functions in the random extension

A family of functions on `ω` in an extension by random reals, indexed by a set of the ground
model, is named by a table in the ground model. A bounded statement about the family which is true
in the extension holds at almost all points of some condition in the generic filter.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomTable

open TransitiveModel MeasureTheory Filter FilterMiller CccPrecaliber MeasureRep

variable {M : CTM.{u}} {κ : ZFSet.{u}} {hκ : κ ∈ M.carrier} {hω : ZFSet.omega ⊆ κ}
  {E p₀ w ξ : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The conditions which contain the point `x`. -/
@[expose] def pointFilter (P : ZFSet.{u}) (x : ZFSet.{u} → Bool) : Set ZFSet.{u} :=
  {p | p ∈ P ∧ x ∈ randomSet p}

/-- A true bounded statement about the generic filter holds almost everywhere on a condition in
the filter. -/
theorem exists_ae_of_pureDelta0 (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G)
    {φ : (ℕ → ZFSet.{u}) → Prop} (hφ : PureDelta0 φ) (l : List ZFSet.{u})
    (hl : ∀ x ∈ l, x ∈ M.carrier)
    (h : φ (envCons (genericSet (randomPoset M.carrier κ hκ hω) G) fun i ↦ l.getD i ∅)) :
    ∃ p ∈ G, ∀ᵐ x ∂coinMeasure.{u}, x ∈ randomSet p →
      IsGeneric (randomPoset M.carrier κ hκ hω)
          (pointFilter (randomPoset M.carrier κ hκ hω).P x) ∧
        φ (envCons (genericSet (randomPoset M.carrier κ hκ hω)
          (pointFilter (randomPoset M.carrier κ hκ hω).P x)) fun i ↦ l.getD i ∅) := by
  obtain ⟨p, hp, hf⟩ := hφ.exists_condition hG hl h
  refine ⟨p, hp, ?_⟩
  filter_upwards [ae_generic hκ hω] with x hx hxp
  exact ⟨hx, hf _ hx ⟨hG.subset hp, hxp⟩⟩

/-- A condition in `Γ` gives the entry of the table `E` for `ξ`, `k` and `j`. -/
@[expose] def Gives (Γ Z Q E ξ k j : ZFSet.{u}) : Prop :=
  ∃ p ∈ Γ, ∃ z ∈ Z, ∃ y ∈ Q, y = ZFSet.pair k j ∧ z = ZFSet.pair ξ y ∧ ZFSet.pair p z ∈ E

theorem pureDelta0_gives (γ z q e a b c : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Gives (ρ γ) (ρ z) (ρ q) (ρ e) (ρ a) (ρ b) (ρ c)) :=
  .bex γ (.bex (z + 1) (.bex (q + 2) ((PureDelta0.isPair (b + 3) (c + 3) 0).and
    ((PureDelta0.isPair (a + 3) 0 1).and (PureDelta0.pair_mem 2 1 (e + 3))))))

/-- The entries of a table for the indices in `w`. -/
@[expose] def entries (w : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod w (ZFSet.prod ZFSet.omega ZFSet.omega)

theorem entries_mem (hw : w ∈ M.carrier) : entries w ∈ M.carrier :=
  prod_mem hw (prod_mem omega_mem omega_mem)

theorem entry_mem_entries (hξ : ξ ∈ w) (k j : ℕ) : entry ξ k j ∈ entries w :=
  ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.pair_mem_prod.mpr ⟨en_mem_omega _, en_mem_omega _⟩⟩

theorem gives_iff {P : ForcingPoset M.carrier} {F : Set ZFSet.{u}} (hF : ∀ p ∈ F, p ∈ P.P)
    (hξ : ξ ∈ w) (k j : ℕ) :
    Gives (genericSet P F) (entries w) (ZFSet.prod ZFSet.omega ZFSet.omega) E ξ (zfNat k)
      (zfNat j) ↔ ∃ p ∈ F, ZFSet.pair p (entry ξ k j) ∈ E := by
  constructor
  · rintro ⟨p, hp, _, _, _, _, rfl, rfl, h⟩
    exact ⟨p, (mem_genericSet hF).mp hp, h⟩
  · rintro ⟨p, hp, h⟩
    exact ⟨p, (mem_genericSet hF).mpr hp, _, entry_mem_entries hξ k j, _,
      ZFSet.pair_mem_prod.mpr ⟨en_mem_omega k, en_mem_omega j⟩, rfl, rfl, h⟩

theorem gives_iff_reads {x : ZFSet.{u} → Bool} (hξ : ξ ∈ w) (k j : ℕ) :
    Gives (genericSet (randomPoset M.carrier κ hκ hω)
        (pointFilter (randomPoset M.carrier κ hκ hω).P x)) (entries w)
      (ZFSet.prod ZFSet.omega ZFSet.omega) E ξ (zfNat k) (zfNat j) ↔
      Reads (randomPoset M.carrier κ hκ hω).P E (entry ξ k j) x :=
  (gives_iff (fun _ (h : _ ∧ _) ↦ h.1) hξ k j).trans
    ⟨fun ⟨p, h, h'⟩ ↦ ⟨p, h.1, h.2, h'⟩, fun ⟨p, h, h', h''⟩ ↦ ⟨p, ⟨h, h'⟩, h''⟩⟩

/-- The table names functions, and they differ from some coordinate on. -/
private def IsFamily (Γ w o Z Q E : ZFSet.{u}) : Prop :=
  (∀ ξ ∈ w, ∀ k ∈ o, (∃ j ∈ o, Gives Γ Z Q E ξ k j) ∧
    ∀ i ∈ o, ∀ j ∈ o, Gives Γ Z Q E ξ k i → Gives Γ Z Q E ξ k j → i = j) ∧
  ∀ ξ ∈ w, ∀ η ∈ w, ¬ ξ = η → ∃ l ∈ o, ∀ k ∈ o, l ⊆ k → ∀ j ∈ o,
    Gives Γ Z Q E ξ k j → ¬ Gives Γ Z Q E η k j

private theorem pureDelta0_isFamily : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    IsFamily (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5)) :=
  .and (.ball 1 (.ball 3 (.and (.bex 4 (pureDelta0_gives 3 6 7 8 2 1 0))
    (.ball 4 (.ball 5 (.imp (pureDelta0_gives 4 7 8 9 3 2 1)
      (.imp (pureDelta0_gives 4 7 8 9 3 2 0) (.eq 1 0))))))))
    (.ball 1 (.ball 2 (.imp (PureDelta0.eq 1 0).not (.bex 4 (.ball 5 (.imp (.subset 1 0)
      (.ball 6 (.imp (pureDelta0_gives 5 8 9 10 4 1 0)
        (pureDelta0_gives 5 8 9 10 3 1 0).not))))))))

private theorem isFamily_iff {P : ForcingPoset M.carrier} {F : Set ZFSet.{u}}
    (hF : ∀ p ∈ F, p ∈ P.P) :
    IsFamily (genericSet P F) w ZFSet.omega (entries w) (ZFSet.prod ZFSet.omega ZFSet.omega) E ↔
      (∀ ξ ∈ w, ∀ k : ℕ, (∃ j, ∃ p ∈ F, ZFSet.pair p (entry ξ k j) ∈ E) ∧
        ∀ i j, (∃ p ∈ F, ZFSet.pair p (entry ξ k i) ∈ E) →
          (∃ p ∈ F, ZFSet.pair p (entry ξ k j) ∈ E) → i = j) ∧
      ∀ ξ ∈ w, ∀ η ∈ w, ξ ≠ η → ∃ l : ℕ, ∀ k ≥ l, ∀ j,
        (∃ p ∈ F, ZFSet.pair p (entry ξ k j) ∈ E) →
          ¬ ∃ p ∈ F, ZFSet.pair p (entry η k j) ∈ E := by
  have h {ξ : ZFSet.{u}} (hξ : ξ ∈ w) := gives_iff (E := E) hF hξ
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨fun ξ hξ k ↦ ⟨?_, fun i j hi hj ↦ ?_⟩, fun ξ hξ η hη hne ↦ ?_⟩
    · obtain ⟨j, hj, hg⟩ := (h1 ξ hξ _ (zfNat_mem_omega k)).1
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact ⟨j, (h hξ k j).mp hg⟩
    · exact zfNat_injective ((h1 ξ hξ _ (zfNat_mem_omega k)).2 _ (zfNat_mem_omega i) _
        (zfNat_mem_omega j) ((h hξ k i).mpr hi) ((h hξ k j).mpr hj))
    · obtain ⟨l, hl, hg⟩ := h2 ξ hξ η hη hne
      obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
      exact ⟨l, fun k hk j h3 h4 ↦ hg _ (zfNat_mem_omega k) (zfNat_subset_iff.mpr hk) _
        (zfNat_mem_omega j) ((h hξ k j).mpr h3) ((h hη k j).mpr h4)⟩
  · rintro ⟨h1, h2⟩
    refine ⟨fun ξ hξ k hk ↦ ?_, fun ξ hξ η hη hne ↦ ?_⟩
    · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      refine ⟨?_, fun i hi j hj h3 h4 ↦ ?_⟩
      · obtain ⟨j, hj⟩ := (h1 ξ hξ k).1
        exact ⟨_, zfNat_mem_omega j, (h hξ k j).mpr hj⟩
      · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
        rw [(h1 ξ hξ k).2 i j ((h hξ k i).mp h3) ((h hξ k j).mp h4)]
    · obtain ⟨l, hl⟩ := h2 ξ hξ η hη hne
      refine ⟨_, zfNat_mem_omega l, fun k hk hlk j hj h3 h4 ↦ ?_⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact hl k (zfNat_subset_iff.mp hlk) j ((h hξ k j).mp h3) ((h hη k j).mp h4)

/-- A family of functions in the extension, with indices in a set of the ground model, any two of
which differ from some coordinate on, is named by a table in the ground model. -/
theorem exists_table_of_extension (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G)
    (hw : w ∈ M.carrier) {Y : ZFSet.{u}}
    (hY : Y ∈ (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier) (f : ZFSet.{u} → ℕ → ℕ)
    (hf : ∀ ξ ∈ w, ∀ k j, entry ξ k j ∈ Y ↔ f ξ k = j)
    (hd : ∀ ξ ∈ w, ∀ η ∈ w, ξ ≠ η → ∃ l, ∀ k ≥ l, f ξ k ≠ f η k) :
    ∃ E ∈ M.carrier, ∃ p₀ ∈ G, IsTable (randomPoset M.carrier κ hκ hω) E ∧
      NamesFunctions (randomPoset M.carrier κ hκ hω).P w E p₀ ∧
      (∀ᵐ x ∂coinMeasure.{u}, x ∈ randomSet p₀ → ∀ ξ ∈ w, ∀ η ∈ w, ξ ≠ η →
        ∃ l : ℕ, ∀ k ≥ l, ∀ j, Reads (randomPoset M.carrier κ hκ hω).P E (entry ξ k j) x →
          ¬ Reads (randomPoset M.carrier κ hκ hω).P E (entry η k j) x) ∧
      ∀ ξ ∈ w, ∀ k j, f ξ k = j ↔ ∃ p ∈ G, ZFSet.pair p (entry ξ k j) ∈ E := by
  obtain ⟨E, hE, hEt, hEY⟩ := exists_decisions M _ hG hY (entries_mem hw)
  have hEf (ξ : ZFSet.{u}) (hξ : ξ ∈ w) (k j : ℕ) :
      f ξ k = j ↔ ∃ p ∈ G, ZFSet.pair p (entry ξ k j) ∈ E :=
    (hf ξ hξ k j).symm.trans (hEY _ (entry_mem_entries hξ k j))
  have htrue := (isFamily_iff (w := w) (E := E) hG.subset).mpr
    ⟨fun ξ hξ k ↦ ⟨⟨_, (hEf ξ hξ k _).mp rfl⟩, fun i j hi hj ↦
      ((hEf ξ hξ k i).mpr hi).symm.trans ((hEf ξ hξ k j).mpr hj)⟩, fun ξ hξ η hη hne ↦ by
      obtain ⟨l, hl⟩ := hd ξ hξ η hη hne
      exact ⟨l, fun k hk j h1 h2 ↦
        hl k hk (((hEf ξ hξ k j).mpr h1).trans ((hEf η hη k j).mpr h2).symm)⟩⟩
  obtain ⟨p, hp, h⟩ := exists_ae_of_pureDelta0 hG pureDelta0_isFamily
    [w, ZFSet.omega, entries w, ZFSet.prod ZFSet.omega ZFSet.omega, E]
    (by simp [hw, hE, entries_mem hw, omega_mem (M := M.carrier),
      prod_mem (omega_mem (M := M.carrier)) omega_mem]) htrue
  have hr (x : ZFSet.{u} → Bool) (z : ZFSet.{u}) :
      (∃ p ∈ pointFilter (randomPoset M.carrier κ hκ hω).P x, ZFSet.pair p z ∈ E) ↔
        Reads (randomPoset M.carrier κ hκ hω).P E z x :=
    ⟨fun ⟨p, h, h'⟩ ↦ ⟨p, h.1, h.2, h'⟩, fun ⟨p, h, h', h''⟩ ↦ ⟨p, ⟨h, h'⟩, h''⟩⟩
  refine ⟨E, hE, p, hp, hEt, ?_, ?_, hEf⟩
  · unfold NamesFunctions
    filter_upwards [h] with x hx hxp
    have h := ((isFamily_iff (w := w) (E := E) (hx hxp).1.subset).mp (hx hxp).2).1
    simpa only [hr] using h
  · filter_upwards [h] with x hx hxp
    have h := ((isFamily_iff (w := w) (E := E) (hx hxp).1.subset).mp (hx hxp).2).2
    simpa only [hr] using h

/-- Enumerations of the coins which decide a table can be chosen in the ground model. -/
theorem exists_names (hE : E ∈ M.carrier) (hEt : IsTable (randomPoset M.carrier κ hκ hω) E)
    (hp : p₀ ∈ (randomPoset M.carrier κ hκ hω).P)
    (hf : NamesFunctions (randomPoset M.carrier κ hκ hω).P w E p₀)
    (hd : ∀ᵐ x ∂coinMeasure.{u}, x ∈ randomSet p₀ → ∀ ξ ∈ w, ∀ η ∈ w, ξ ≠ η →
      ∃ l : ℕ, ∀ k ≥ l, ∀ j, Reads (randomPoset M.carrier κ hκ hω).P E (entry ξ k j) x →
        ¬ Reads (randomPoset M.carrier κ hκ hω).P E (entry η k j) x) (hw : w ∈ M.carrier) :
    ∃ ee, Names hκ hω E p₀ ee w := by
  have hi : Definable1 M.carrier (IsInjection ZFSet.omega κ) := by
    have h : DefinablePred M.carrier (fun ρ ↦ ∃ a ∈ M.carrier, ∃ b ∈ M.carrier,
        a = ZFSet.omega ∧ b = κ ∧ IsInjection a b (ρ 0)) :=
      .ex' (.ex' (.and (DefinablePred.eq_const omega_mem 1) (.and (DefinablePred.eq_const hκ 0)
        (PureDelta0.isInjection 1 0 2).toDefinablePred)))
    exact h.of_iff fun ρ _ ↦ ⟨fun ⟨_, _, _, _, h, h', hi⟩ ↦ h ▸ h' ▸ hi,
      fun h ↦ ⟨_, omega_mem, _, hκ, rfl, rfl, h⟩⟩
  have hQ : ZFSet.prod ZFSet.omega.{u} ZFSet.omega ∈ M.carrier := prod_mem omega_mem omega_mem
  obtain ⟨ee, hee, heef, hR⟩ := Singular.select_rel hw (funsIn_mem omega_mem hκ)
    (R := fun ξ e ↦ IsInjection ZFSet.omega κ e ∧ (∀ n ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega,
      ZFSet.pair i n ∈ e) ∧ ∀ z ∈ ZFSet.prod ZFSet.omega ZFSet.omega,
        Supported (randomPoset M.carrier κ hκ hω) E e (ZFSet.pair ξ z))
    (by zfdef [hi, definable2_supported hE]) fun ξ hξ ↦ by
      obtain ⟨e, he, h1, h2, h3⟩ := exists_supported hκ hω hE (trans hw hξ)
      refine ⟨e, he, h1, fun n hn ↦ ?_, h3⟩
      obtain ⟨i, hi⟩ := mem_ran.mp (h2 hn)
      exact ⟨i, (ZFSet.pair_mem_prod.mp (h1.1.1 hi)).1, hi⟩
  have happ (ξ : ZFSet.{u}) (hξ : ξ ∈ w) : ZFSet.pair ξ (apply ee ξ) ∈ ee := by
    obtain ⟨e, he, -⟩ := heef.2 ξ hξ
    rwa [apply_eq_of_mem (isFunction_of_isFunc heef) he]
  exact ⟨ee, hE, hEt, hp, hf, hd, hw, hee,
    fun ξ hξ ↦ (ZFSet.pair_mem_prod.mp (heef.1 (happ ξ hξ))).2, fun ξ hξ ↦ (hR _ _ (happ ξ hξ)).1,
    fun ξ hξ n hn ↦ by
      obtain ⟨i, -, hi⟩ := (hR _ _ (happ ξ hξ)).2.1 n hn
      exact mem_ran.mpr ⟨i, hi⟩,
    fun ξ hξ ↦ (hR _ _ (happ ξ hξ)).2.2⟩

end TopologyByExample.Forcing.RandomTable
