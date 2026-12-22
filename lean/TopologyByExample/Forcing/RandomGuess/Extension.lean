/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Stages
public import TopologyByExample.Forcing.RandomGuess.Thread

/-!
# Extending good conditions

We state what is preserved along a countable support iteration. A good generic condition `q` at the
stage `β` is extended to a good generic condition at the stage `α`, such that demands on a table of
names, which are met by an interpretation of the table at the stage `β`, are met at the stage `α`.

The set of bad tests may be given by a name for a stage `β₀`. Then `β₀ ⊆ β ⊆ α`, and the notions are
in the namespace `Relative`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PPointLimit.Setup PartitionTight

/-- The parameters of the preservation theorem belong to the elementary submodel `N`. -/
structure Ctx {M : CTM.{u}} {κ α : ZFSet.{u}} (S : CSIterSpec M κ) (hα : α ∈ insert κ κ)
    (T : TestSystem.{u}) (R O J z θ N : ZFSet.{u}) : Prop where
  model : Model M.carrier θ N
  power : powersetIn M.carrier (P S hα).P ∈ heredCardLtIn M.carrier θ
  has : Has N (P S hα)
  sys : T.Mem N
  rates : R ∈ N
  up : O ∈ N
  index : J ∈ N
  param : z ∈ N
  trace : ∀ x ∈ T.X, x ∈ N ↔ x ∈ T.K

/-- Demands on the table `D` for `Q` below the condition `p`, together with an interpretation `E` of
the table for `P`, in the submodel `N`. -/
structure Problem {V : Set ZFSet.{u}} [TransitiveModel V] (T : TestSystem.{u}) (R N : ZFSet.{u})
    (P Q : ForcingPoset V) (k p W D E Z : ZFSet.{u}) (c : ℕ) : Prop where
  cond : p ∈ Q.P
  cond_mem : p ∈ N
  rated : Rated R W
  small_mem : W ∈ N
  table : Table Q grid T.A W D
  table_mem : D ∈ N
  values : Table P grid T.A W E
  values_mem : E ∈ N
  demand : Demand (zfNat c) Z
  demand_mem : Z ∈ N
  reads : Reads T.A P Q k E D (restrict p k) p

/-- **Extension of good conditions** from earlier stages to the stage `α`. -/
def ExtendsAt {M : CTM.{u}} {κ α : ZFSet.{u}} (S : CSIterSpec M κ) (T : TestSystem.{u})
    (R O J z : ZFSet.{u}) (hα : α ∈ insert κ κ) : Prop :=
  ∀ {θ N β q p W D E Z : ZFSet.{u}} {c : ℕ}, Ctx S hα T R O J z θ N → ∀ hβ : β ∈ insert κ κ,
    β ⊆ α → β ∈ N → IsNGenericIn M.carrier (P S hβ) N q → GoodAt T R (P S hβ) N q →
    Problem T R N (P S hβ) (P S hα) β p W D E Z c →
    ∃ r, Master (P S hα) N β q p r ∧ GoodAt T R (P S hα) N r ∧ ∀ v, (P S hα).Le v r →
      (P S hβ).Le (restrict v β) (restrict p β) → FreeOn (P S hβ) T.bad E Z (restrict v β) →
        FreeOn (P S hα) T.bad D Z v

/-- The set of bad tests is given at the stage `β₀` by the set `Bd` of pairs of a condition and a
test. The condition `w` of a later stage makes the test `a` bad if its restriction to `β₀` does. -/
def BadAt (β₀ Bd w a : ZFSet.{u}) : Prop := ZFSet.pair (restrict w β₀) a ∈ Bd

/-- The set `Bd` of pairs of a condition at the stage `β₀` and a test belongs to the model and is
closed under strengthening of conditions. If `(a, b)` is in `O`, then `b` is bad whenever `a` is
bad. -/
structure BadName {M : CTM.{u}} {κ β₀ : ZFSet.{u}} (S : CSIterSpec M κ) (h₀ : β₀ ∈ insert κ κ)
    (O Bd : ZFSet.{u}) : Prop where
  mem : Bd ∈ M.carrier
  down : ∀ t t' a, (P S h₀).Le t' t → ZFSet.pair t a ∈ Bd → ZFSet.pair t' a ∈ Bd
  up : ∀ t a b, ZFSet.pair a b ∈ O → ZFSet.pair t a ∈ Bd → ZFSet.pair t b ∈ Bd

/-- The test system in the extension by the generic set `K` for a stage after `β₀`. -/
noncomputable def systemAt (T : TestSystem.{u}) (β₀ Bd : ZFSet.{u}) (K : Set ZFSet.{u}) :
    TestSystem.{u} :=
  { T with bad := ZFSet.sep (fun a ↦ ∃ t ∈ K, BadAt β₀ Bd t a) (ZFSet.sUnion (ZFSet.sUnion Bd)) }

/-- The bad tests of this system. -/
theorem mem_systemAt_bad {T : TestSystem.{u}} {β₀ Bd a : ZFSet.{u}} {K : Set ZFSet.{u}} :
    a ∈ (systemAt T β₀ Bd K).bad ↔ ∃ t ∈ K, BadAt β₀ Bd t a := by
  unfold systemAt
  rw [ZFSet.mem_sep]
  refine ⟨fun h ↦ h.2, fun ⟨t, ht, h⟩ ↦ ⟨?_, t, ht, h⟩⟩
  exact ZFSet.mem_sUnion.mpr ⟨{restrict t β₀, a}, ZFSet.mem_sUnion.mpr
    ⟨_, h, by simp [ZFSet.pair]⟩, by simp⟩

/-- **Extension of good conditions** from earlier stages to the stage `α`, for a set of bad tests
which is given at the stage `β₀`. -/
def Relative.ExtendsAt {M : CTM.{u}} {κ α : ZFSet.{u}} (S : CSIterSpec M κ) (T : TestSystem.{u})
    (β₀ Bd R O J z : ZFSet.{u}) (hα : α ∈ insert κ κ) : Prop :=
  ∀ {θ N β q p W D E Z : ZFSet.{u}} {c : ℕ}, Ctx S hα T R O J z θ N → ∀ hβ : β ∈ insert κ κ,
    β₀ ⊆ β → β ⊆ α → β ∈ N → IsNGenericIn M.carrier (P S hβ) N q →
    GoodAt T (BadAt β₀ Bd) R (P S hβ) N q → Problem T R N (P S hβ) (P S hα) β p W D E Z c →
    ∃ r, Master (P S hα) N β q p r ∧ GoodAt T (BadAt β₀ Bd) R (P S hα) N r ∧
      ∀ v, (P S hα).Le v r → (P S hβ).Le (restrict v β) (restrict p β) →
        FreeOn (P S hβ) (BadAt β₀ Bd) E Z (restrict v β) → FreeOn (P S hα) (BadAt β₀ Bd) D Z v

section Stage

variable {M : CTM.{u}} {κ k l β : ZFSet.{u}} {S : CSIterSpec M κ} {T : TestSystem.{u}}
  {hβ : β ∈ insert κ κ} {R O J z θ N C W E Z t : ZFSet.{u}}

/-- The parameters belong to the submodel at earlier stages. -/
theorem Ctx.stage (h : Ctx S hβ T R O J z θ N) (hk : k ∈ insert κ κ) (hkβ : k ⊆ β) (hkN : k ∈ N) :
    Ctx S hk T R O J z θ N := by
  obtain ⟨h1, h2, h3⟩ := csIter_reflect_stage S h.model.mem h.model.regular hβ h.power h.model.elem
    h.has.carrier h.has.order hk hkβ hkN
  exact { h with power := h3, has := ⟨h1, h2⟩ }

section Bad

variable {β₀ O₁ Bd w w' a : ZFSet.{u}} {h₀ : β₀ ∈ insert κ κ}

/-- Being bad is definable. -/
theorem BadName.definable (h : BadName S h₀ O₁ Bd) : Definable2 M.carrier (BadAt β₀ Bd) := by
  have h1 := h.mem
  have h2 := csIter_mem_M S h₀
  unfold BadAt
  zfdef

/-- Stronger conditions make more tests bad. -/
theorem BadName.mono (h : BadName S h₀ O₁ Bd) (hle : (P S hβ).Le w' w) (ha : BadAt β₀ Bd w a) :
    BadAt β₀ Bd w' a := h.down _ _ _ (csIter_le_restrict S h₀ hβ hle) ha

/-- Only the restriction of the condition matters. -/
theorem badAt_restrict (h : β₀ ⊆ k) : BadAt β₀ Bd (restrict w k) a ↔ BadAt β₀ Bd w a := by
  unfold BadAt
  rw [restrict_restrict_of_subset h]

end Bad

/-- Freeness for tables at an earlier stage does not depend on the stage. -/
theorem Relative.freeOn_iff (hk : k ∈ insert κ κ) (hkβ : k ⊆ β) (hE : Table (P S hk) grid C W E)
    {bad : ZFSet.{u} → ZFSet.{u} → Prop} (ht : t ∈ (P S hk).P) :
    FreeOn (P S hβ) bad E Z t ↔ FreeOn (P S hk) bad E Z t := by
  refine ⟨fun h w hw ↦ h w (lift_le hβ hkβ hw), fun h w hw z hz a ha ↦ h w ?_ z hz a ha⟩
  exact (csIter_le_iff_of_mem S hk hβ hkβ (hE.mem ha).1 ht).mp hw

end Stage

/-! ### Labels -/

namespace Relative

/-- A label consists of a condition `s`, the number `c` of rows in use, the set `W` of small pairs,
the table `D`, the demands `Z`, and two interpretations of the table. -/
noncomputable def labelSet (s c W D Z F E : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair s (ZFSet.pair c (ZFSet.pair W (ZFSet.pair D (ZFSet.pair Z (ZFSet.pair F E)))))

/-- The components of a label are determined by the label. -/
theorem lab_inj {s c W D Z F E s' c' W' D' Z' F' E' : ZFSet.{u}} :
    labelSet s c W D Z F E = labelSet s' c' W' D' Z' F' E' ↔
      s = s' ∧ c = c' ∧ W = W' ∧ D = D' ∧ Z = Z' ∧ F = F' ∧ E = E' := by
  simp only [labelSet, ZFSet.pair_inj]

section Labels

variable {M : CTM.{u}} {κ β : ZFSet.{u}} (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ)
  (T : TestSystem.{u}) (bad : ZFSet.{u} → ZFSet.{u} → Prop) (R N w e : ZFSet.{u})

/-- Freeness, by a formula relativised to the model. -/
def FreeV (E Z u : ZFSet.{u}) : Prop := ∀ w ∈ (P S hβ).P, (P S hβ).Le w u → ∀ z ∈ Z,
  ∀ a ∈ M.carrier, ZFSet.pair w (ZFSet.pair z a) ∈ E → ¬ bad w a

/-- The condition `t` meets the demands of the label in the interpretation at the stage `i`. -/
def Sup (i x t : ZFSet.{u}) : Prop :=
  ∃ s ∈ M.carrier, ∃ c ∈ M.carrier, ∃ W ∈ M.carrier, ∃ D ∈ M.carrier, ∃ Z ∈ M.carrier,
    ∃ F ∈ M.carrier, ∃ E ∈ M.carrier, x = labelSet s c W D Z F E ∧
    (∃ k ∈ M.carrier, ∃ A ∈ M.carrier, ∃ L ∈ M.carrier, AtS S w i k A L ∧
      TableR A L grid T.A W E ∧
      ReadsR T.A A L (P S hβ).P (P S hβ).le k E D (restrict s k) s) ∧ FreeV S hβ bad E Z t

/-- The condition `t` meets the demands of the label in the first interpretation at the stage `i`,
and the second interpretation lies between this one and the table. -/
def PreAt (i x t : ZFSet.{u}) : Prop :=
  ∃ s ∈ M.carrier, ∃ c ∈ M.carrier, ∃ W ∈ M.carrier, ∃ D ∈ M.carrier, ∃ Z ∈ M.carrier,
    ∃ F ∈ M.carrier, ∃ E ∈ M.carrier, x = labelSet s c W D Z F E ∧
    (∃ k ∈ M.carrier, ∃ A ∈ M.carrier, ∃ L ∈ M.carrier, ∃ k' ∈ M.carrier, ∃ A' ∈ M.carrier,
      ∃ L' ∈ M.carrier, AtS S w i k A L ∧ AtS S w (insert i i) k' A' L' ∧
      TableR A L grid T.A W F ∧ TableR A' L' grid T.A W E ∧
      ReadsR T.A A' L' (P S hβ).P (P S hβ).le k' E D (restrict s k') s ∧
      ReadsR T.A A L A' L' k F E (restrict s k) (restrict s k')) ∧ FreeV S hβ bad F Z t

/-- The label `x'` refines `x` and fulfils the task with number `i`. -/
def Ref (i x' x : ZFSet.{u}) : Prop :=
  ∃ s ∈ M.carrier, ∃ c ∈ M.carrier, ∃ W ∈ M.carrier, ∃ D ∈ M.carrier, ∃ Z ∈ M.carrier,
    ∃ F ∈ M.carrier, ∃ E ∈ M.carrier, x = labelSet s c W D Z F E ∧
  ∃ s' ∈ M.carrier, ∃ W' ∈ M.carrier, ∃ D' ∈ M.carrier, ∃ Z' ∈ M.carrier,
    ∃ F' ∈ M.carrier, ∃ E' ∈ M.carrier, x' = labelSet s' (insert c c) W' D' Z' F' E' ∧
    (∀ z ∈ Z, z ∈ Z') ∧
    (∀ r ∈ M.carrier, ∀ e ∈ c, ∀ m ∈ M.carrier, ∀ a ∈ M.carrier,
      (ZFSet.pair r (ZFSet.pair (ZFSet.pair e m) a) ∈ D ↔
        ZFSet.pair r (ZFSet.pair (ZFSet.pair e m) a) ∈ D')) ∧
    (∀ e ∈ i, ∀ m ∈ i, ZFSet.pair e m ∈ Z →
      ∃ a ∈ M.carrier, ZFSet.pair s' (ZFSet.pair (ZFSet.pair e m) a) ∈ D') ∧
    ∃ t ∈ N, (∃ j ∈ ZFSet.omega, ZFSet.pair i (ZFSet.pair t j) ∈ e) ∧
      ((∀ r ∈ (P S hβ).P, ∃ d ∈ t, (P S hβ).Le d r) → ∃ d ∈ t, (P S hβ).Le s' d) ∧
      (TableR (P S hβ).P (P S hβ).le ZFSet.omega T.B T.U t → ∃ n ∈ ZFSet.omega, n ∉ i ∧
        ∃ b ∈ T.hit, ZFSet.pair s' (ZFSet.pair n b) ∈ t) ∧
      ((∃ ρ ∈ R, TableR (P S hβ).P (P S hβ).le ZFSet.omega T.A ρ t) → ∀ r ∈ M.carrier,
        ∀ m ∈ M.carrier, ∀ a ∈ M.carrier,
          (ZFSet.pair r (ZFSet.pair (ZFSet.pair c m) a) ∈ D' ↔
            ZFSet.pair r (ZFSet.pair m a) ∈ t))

/-- The set of labels. -/
noncomputable def labels : ZFSet.{u} := ZFSet.sep (fun x ↦ ∃ s ∈ N, ∃ c ∈ ZFSet.omega, ∃ W ∈ N,
  ∃ D ∈ N, ∃ Z ∈ N, ∃ F ∈ N, ∃ E ∈ N, x = labelSet s c W D Z F E ∧ s ∈ (P S hβ).P ∧
    (∀ e ∈ ZFSet.omega, ∃ ρ ∈ R, ∀ m ∈ M.carrier, ∀ a ∈ M.carrier,
      ZFSet.pair (ZFSet.pair e m) a ∈ W → ZFSet.pair m a ∈ ρ) ∧
    TableR (P S hβ).P (P S hβ).le grid T.A W D ∧ (∀ z ∈ Z, ∃ e ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega,
      z = ZFSet.pair e m ∧ e ∈ c) ∧ ∀ e ∈ c, ∃ k ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
        (ZFSet.pair e m ∈ Z ↔ m ∉ k)) N

variable {S hβ T bad R N w e}

/-- The set of labels belongs to the model. -/
theorem labels_mem (hT : T.IsIn M.carrier) (hR : R ∈ M.carrier) (hN : N ∈ M.carrier) :
    labels S hβ T R N ∈ M.carrier := by
  obtain ⟨hA, -⟩ := hT
  have hg : grid ∈ M.carrier := prod_mem omega_mem omega_mem
  have hP := (P S hβ).P_mem
  have hL := (P S hβ).le_mem
  unfold labels TableR labelSet
  exact sep_mem_of_definable (by zfdef) hN

theorem definable_sup (hT : T.IsIn M.carrier) (hb : Definable2 M.carrier bad)
    (hw : w ∈ M.carrier) : Definable3 M.carrier (Sup S hβ T bad w) := by
  obtain ⟨hA, -, hbad, -⟩ := hT
  have hg : grid ∈ M.carrier := prod_mem omega_mem omega_mem
  have hP := (P S hβ).P_mem
  have hL := (P S hβ).le_mem
  have hle := definable_le (P S hβ)
  have hG := csIterGraph_mem S
  unfold Sup FreeV AtS TableR ReadsR labelSet
  zfdef [hle, hb]

theorem definable_pre (hT : T.IsIn M.carrier) (hb : Definable2 M.carrier bad)
    (hw : w ∈ M.carrier) : Definable3 M.carrier (PreAt S hβ T bad w) := by
  obtain ⟨hA, -, hbad, -⟩ := hT
  have hg : grid ∈ M.carrier := prod_mem omega_mem omega_mem
  have hP := (P S hβ).P_mem
  have hL := (P S hβ).le_mem
  have hle := definable_le (P S hβ)
  have hG := csIterGraph_mem S
  unfold PreAt FreeV AtS TableR ReadsR labelSet
  zfdef [hle, hb]

theorem definable_ref (hT : T.IsIn M.carrier) (hR : R ∈ M.carrier) (hN : N ∈ M.carrier)
    (he : e ∈ M.carrier) : Definable3 M.carrier (Ref S hβ T R N e) := by
  obtain ⟨hA, -, hbad, hB, hU, hhit, -⟩ := hT
  have hP := (P S hβ).P_mem
  have hL := (P S hβ).le_mem
  have hle := definable_le (P S hβ)
  unfold Ref TableR labelSet
  zfdef [hle]

end Labels

end Relative

end TopologyByExample.Forcing.RandomGuess
