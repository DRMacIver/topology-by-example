/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.PartitionTight.FusionSteps
public import TopologyByExample.Forcing.PartitionTight.Reorder
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Finset.Nat
import TopologyByExample.Forcing.PPoint.LimitPairs
import TopologyByExample.Forcing.PartitionTight.TotallyProper
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.TreePoset.Params

/-!
# Forcings with fusion preserve that positive trees meet a line

Let the conditions of a forcing be ordered by a sequence of orders which allow fusion, such that
for every dense set some `q ≤ₙ p` has finitely many pieces in this set which are predense below `q`.
We show that the forcing has the one-step preservation property for lines. The fusion takes care of
all dense sets and all tables in a countable submodel, one at each step.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver. The finite trace argument was added by
Codex under the direction of Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit CreatureQSet Encodable PartitionForcing

/-! ### Definability -/

section Definable

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {C Ω L K I J S D O e N p : ZFSet.{u}} {ℓ : Line.{u}} {w : Node} {n : ℕ}

/-- The formula for positivity with respect to all orders. -/
private def StrongF (s e i Z P le L J p w₀ : ZFSet.{u}) : Prop :=
  (∀ r ∈ P, ∀ r' ∈ P, ∀ w ∈ ZFSet.omega.{u}, ZFSet.pair r p ∈ le → ZFSet.pair r' r ∈ le →
    ZFSet.pair r w ∈ J → ZFSet.pair r' w ∈ J) ∧
  (∀ r ∈ P, ∀ w ∈ ZFSet.omega.{u}, ∀ u ∈ ZFSet.omega.{u}, ZFSet.pair r p ∈ le →
    ZFSet.pair w₀ w ∈ i → ZFSet.pair w u ∈ e → ZFSet.pair r u ∈ J → ZFSet.pair r w ∈ J) ∧
  ∀ m ∈ ZFSet.omega.{u}, ∀ r ∈ P, ∀ w ∈ ZFSet.omega.{u}, ZFSet.pair r p ∈ le →
    ZFSet.pair w₀ w ∈ i → ZFSet.pair r w ∈ J → ∀ z ∈ Z, ∃ r' ∈ P,
      ZFSet.pair m (ZFSet.pair r' r) ∈ L ∧ ∃ u ∈ ZFSet.omega.{u},
        ZFSet.pair z (ZFSet.pair w u) ∈ s ∧ ZFSet.pair r' u ∈ J

private theorem strongF_iff (h : Fusing V Q L K I) :
    StrongF (stepSet C Ω) oneStep initial (ZFSet.prod Ω ZFSet.omega) Q.P Q.le L J p (nd w) ↔
      Strong Q C Ω L J p w := by
  simp only [StrongF, oneStep, initial, forall_node, exists_node, mem_nodeRel]
  constructor
  · rintro ⟨h1, h2, h3⟩
    refine ⟨fun r r' w hr hr' ↦ h1 r hr.mem_left r' hr'.mem_left w hr hr',
      fun r w x hr hw hJ ↦ h2 r hr.mem_left w _ hr hw ⟨x, rfl⟩ hJ, fun m r w hr hw hJ b hb k ↦ ?_⟩
    obtain ⟨m, rfl⟩ := exists_encode m
    obtain ⟨r', -, hle, u, hu, hJ'⟩ := h3 m r hr.mem_left w hr hw hJ _
      (ZFSet.pair_mem_prod.mpr ⟨hb, zfNat_mem_omega k⟩)
    obtain ⟨-, x, hx, rfl⟩ := mem_stepSet.mp hu
    exact ⟨r', hle, x, hx, hJ'⟩
  · intro h'
    refine ⟨fun r _ r' _ w ↦ h'.down r r' w, ?_, fun m r hr w hrp hw hJ z hz ↦ ?_⟩
    · rintro r - w _ hrp hw ⟨x, rfl⟩ hJ
      exact h'.closed r w x hrp hw hJ
    · obtain ⟨b, hb, k, hk, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨r', hle, x, hx, hJ'⟩ := h'.ext (encode m) r w hrp hw hJ b hb k
      exact ⟨r', (h.le (encode m) r' r hle).mem_left, hle, _, mem_stepSet.mpr ⟨hb, x, hx, rfl⟩, hJ'⟩

/-- The formula which says that a tree meets the line. -/
private def MeetF (P L O n J p w : ZFSet.{u}) : Prop :=
  ∀ x ∈ ZFSet.omega.{u}, ∃ r ∈ P, ZFSet.pair n (ZFSet.pair r p) ∈ L ∧ ∃ u ∈ ZFSet.omega.{u},
    ZFSet.pair r u ∈ J ∧ ZFSet.pair w u ∈ O ∧ ZFSet.pair x u ∈ longRel

private theorem meetF_iff (h : Fusing V Q L K I) :
    MeetF Q.P L (lineRel C ℓ) (zfNat n) J p (nd w) ↔
      Meets C ℓ (treeAt Q.P (ord Q L n) J p) w := by
  simp only [MeetF, forall_node, exists_node, lineRel, longRel, mem_nodeRel]
  constructor
  · intro h1 l
    obtain ⟨r, hr, h2, u, h3, ⟨h4, h5⟩, h6⟩ := h1 (List.replicate l 0)
    exact ⟨u, ⟨r, hr, h.mem_ord.mpr h2, h3⟩, h4, by simpa using h6, h5⟩
  · intro h1 x
    obtain ⟨u, ⟨r, hr, h2, h3⟩, h4, h5, h6⟩ := h1 x.length
    exact ⟨r, hr, h.mem_ord.mp h2, u, h3, ⟨h4, h6⟩, h5⟩

/-- The pairs of nodes in which the second one is longer than the first one. -/
private def longerRel : ZFSet.{u} := nodeRel fun x w ↦ x.length < w.length

/-- The tasks: pairs of a table and a dense set. -/
private def fusionTasks (Q : ForcingPoset V) (C Ω L N : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ S ∈ N, ∃ D ∈ N, t = ZFSet.pair S D ∧
    (∀ r ∈ Q.P, StrongF (stepSet C Ω) oneStep initial (ZFSet.prod Ω ZFSet.omega) Q.P Q.le L S r
      (nd []) ∧ ZFSet.pair r (nd []) ∈ S) ∧
    ∀ m ∈ ZFSet.omega.{u}, ∀ r ∈ Q.P, ∃ d ∈ D, ZFSet.pair m (ZFSet.pair d r) ∈ L) N

private theorem mem_fusionTasks (h : Fusing V Q L K I) : ZFSet.pair S D ∈ fusionTasks Q C Ω L N ↔
    ZFSet.pair S D ∈ N ∧ S ∈ N ∧ D ∈ N ∧
      (∀ r ∈ Q.P, Strong Q C Ω L S r [] ∧ ZFSet.pair r (nd []) ∈ S) ∧
        ∀ m : ℕ, ∀ r ∈ Q.P, ∃ d ∈ D, ZFSet.pair (zfNat m) (ZFSet.pair d r) ∈ L := by
  rw [fusionTasks, ZFSet.mem_sep]
  refine and_congr_right fun _ ↦ ⟨?_, fun ⟨hS, hD, h1, h2⟩ ↦ ⟨S, hS, D, hD, rfl,
    fun r hr ↦ ⟨(strongF_iff h).mpr (h1 r hr).1, (h1 r hr).2⟩, fun m hm ↦ ?_⟩⟩
  · rintro ⟨S', hS, D', hD, he, h1, h2⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hS, hD, fun r hr ↦ ⟨(strongF_iff h).mp (h1 r hr).1, (h1 r hr).2⟩,
      fun m ↦ h2 _ (zfNat_mem_omega m)⟩
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact h2 m

/-- The table of all pairs gives a task for each dense set. -/
private theorem full_mem_fusionTasks {θ : ZFSet.{u}} (A : ArithModel V θ N) (h : Fusing V Q L K I)
    (hP : Q.P ∈ N) (hD : D ∈ N)
    (hd : ∀ m : ℕ, ∀ r ∈ Q.P, ∃ d ∈ D, ZFSet.pair (zfNat m) (ZFSet.pair d r) ∈ L) :
    ZFSet.pair (ZFSet.prod Q.P ZFSet.omega) D ∈ fusionTasks Q C Ω L N := by
  have hm := A.model
  have hX := Model.prod_mem hm hP A.omega
  have hin {r : ZFSet.{u}} (hr : r ∈ Q.P) (w : Node) :
      ZFSet.pair r (nd w) ∈ ZFSet.prod Q.P ZFSet.omega :=
    ZFSet.pair_mem_prod.mpr ⟨hr, nd_mem_omega w⟩
  refine (mem_fusionTasks h).mpr ⟨elemSubmodel_pair_mem hm.mem hm.regular hm.omega
    hm.elem.2.2 hX hD, hX, hD, fun r hr ↦ ⟨⟨fun _ _ _ _ hr' _ ↦ hin hr'.mem_left _,
      fun _ _ _ hr' _ _ ↦ hin hr'.mem_left _, fun m r' w hr' _ _ b _ k ↦ ?_⟩, hin hr _⟩, hd⟩
  obtain ⟨x, hx⟩ := exists_good C b k
  exact ⟨r', h.refl m r' hr'.mem_left, x, hx, hin hr'.mem_left _⟩

/-- One step of the fusion as a relation between states. A state consists of a condition and a pair
of a table and a node. -/
private def StepF (s c i Z P le L O N e n p y p' y' : ZFSet.{u}) : Prop :=
  ∃ J ∈ N, ∃ w ∈ ZFSet.omega.{u}, y = ZFSet.pair J w ∧
    ∃ J' ∈ N, ∃ w' ∈ ZFSet.omega.{u}, y' = ZFSet.pair J' w' ∧
      (p' ∈ N ∧ ZFSet.pair n (ZFSet.pair p' p) ∈ L) ∧ StrongF s c i Z P le L J' p' w' ∧
        ZFSet.pair p' w' ∈ J' ∧ MeetF P L O (insert n n) J' p' w' ∧
          (ZFSet.pair w w' ∈ O ∧ ZFSet.pair w w' ∈ longerRel) ∧ Traces P O J' w' J w ∧
            ∃ S ∈ N, ∃ D ∈ N, ZFSet.pair n (ZFSet.pair S D) ∈ e ∧
              (∃ c ∈ N, c ∈ D ∧ ZFSet.pair p' c ∈ le) ∧ ∃ v ∈ ZFSet.omega.{u}, Traces P O J' w' S v

private theorem definable_strongF {s c i Z P le : ZFSet.{u}} (hs : s ∈ V) (hc : c ∈ V) (hi : i ∈ V)
    (hZ : Z ∈ V) (hP : P ∈ V) (hle : le ∈ V) (hL : L ∈ V) :
    Definable3 V (StrongF s c i Z P le L) := by
  unfold StrongF
  zfdef

private theorem definable_stepF {s c i Z P le : ZFSet.{u}} (hs : s ∈ V) (hc : c ∈ V) (hi : i ∈ V)
    (hZ : Z ∈ V) (hP : P ∈ V) (hle : le ∈ V) (hL : L ∈ V) (hO : O ∈ V) (hN : N ∈ V) (he : e ∈ V) :
    DefinablePred V (fun ρ ↦ StepF s c i Z P le L O N e (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  have hS := definable_strongF (V := V) hs hc hi hZ hP hle hL
  have hlong : longRel ∈ V := longRel_mem
  have hlonger : longerRel ∈ V := by
    have hV := arithClosed_reals (V := V)
    exact nodeRel_mem (by arith hV)
  unfold StepF MeetF Traces
  zfdef [hS]

end Definable

/-! ### The fusion sequence -/

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {C Ω L K I J₀ S D θ N p₀ : ZFSet.{u}} {ℓ : Line.{u}} {w₀ : Node}

/-- The properties of a fusion sequence of conditions, tables and nodes. -/
private structure Run (Q : ForcingPoset V) (C Ω L N : ZFSet.{u}) (ℓ : Line.{u})
    (p J : ℕ → ZFSet.{u}) (w : ℕ → Node) : Prop where
  mem : ∀ i, p i ∈ N ∧ p i ∈ Q.P
  strong : ∀ i, Strong Q C Ω L (J i) (p i) (w i)
  node : ∀ i, ZFSet.pair (p i) (nd (w i)) ∈ J i
  le : ∀ i, ZFSet.pair (zfNat i) (ZFSet.pair (p (i + 1)) (p i)) ∈ L
  long : ∀ i, (w i).length < (w (i + 1)).length
  trace : ∀ i, Traces Q.P (lineRel C ℓ) (J (i + 1)) (nd (w (i + 1))) (J i) (nd (w i))
  task : ∀ S D, ZFSet.pair S D ∈ fusionTasks Q C Ω L N →
    ∃ i, (∃ c ∈ N, c ∈ D ∧ Q.Le (p (i + 1)) c) ∧
      ∃ s : Node, Traces Q.P (lineRel C ℓ) (J (i + 1)) (nd (w (i + 1))) S (nd s)

private theorem exists_run (A : ArithModel V θ N) (h : Fusing V Q L K I) (hP : Q.P ∈ N)
    (hl : Q.le ∈ N) (hL : L ∈ N) (hC : C ∈ N) (hΩN : Ω ∈ N) (hF : Fast C Ω ℓ (reals N))
    (hs : ℓ.Steep C) (hO : lineRel C ℓ ∈ V) (hΩ : ∃ b, b ∈ Ω) (hpN : p₀ ∈ N) (hp : p₀ ∈ Q.P)
    (hJN : J₀ ∈ N) (hJ : Strong Q C Ω L J₀ p₀ w₀) (hw : ZFSet.pair p₀ (nd w₀) ∈ J₀)
    (hm : Meets C ℓ (treeAt Q.P (ord Q L 0) J₀ p₀) w₀) :
    ∃ f ∈ V, ZFSet.IsFunc ZFSet.omega Q.P f ∧ ∃ p J w, (∀ i, apply f (zfNat i) = p i) ∧
      p 0 = p₀ ∧ J 0 = J₀ ∧ w 0 = w₀ ∧ Run Q C Ω L N ℓ p J w := by
  have hm' := A.model
  have hNV : N ∈ V := hm'.elem.1
  have hωV : ZFSet.omega.{u} ∈ V := omega_mem
  have hst := hm'.trans (A.stepSet_mem hC hΩN)
  have hc := hm'.trans A.oneStep_mem
  have hi := hm'.trans A.initial_mem
  have hZ : ZFSet.prod Ω ZFSet.omega ∈ V := prod_mem (hm'.trans hΩN) hωV
  have hPV := Q.P_mem
  have hlV := Q.le_mem
  have hLV := h.mem
  -- Enumerate the tasks.
  have hTk : fusionTasks Q C Ω L N ∈ V := by
    have hS := definable_strongF (V := V) hst hc hi hZ hPV hlV hLV
    have h0 : nd.{u} [] ∈ V := zfNat_mem _
    exact sep_mem_of_definable (by zfdef [hS]) hNV
  have ht := full_mem_fusionTasks (C := C) (Ω := Ω) A h hP hP fun m r hr ↦ ⟨r, hr, h.refl m r hr⟩
  obtain ⟨e, he, hen⟩ := hasSurjectionIn_of_hasInjectionIn hTk omega_mem ht
    (isCountableIn_of_subset hTk hNV (fun _ h ↦ (ZFSet.mem_sep.mp h).1) hm'.elem.2.1)
  have hB : ZFSet.prod N ZFSet.omega ∈ V := prod_mem hNV hωV
  obtain ⟨g, hg, hgf, a, b, ha0, hb0, hab, hstep⟩ := partial_sequence hPV hB hp
    (ZFSet.pair_mem_prod.mpr ⟨hJN, nd_mem_omega w₀⟩)
    (definable_stepF (V := V) hst hc hi hZ hPV hlV hLV hO hNV he)
  have habm (i : ℕ) : a i ∈ Q.P ∧ b i ∈ ZFSet.prod N ZFSet.omega :=
    ZFSet.pair_mem_prod.mp (hab i ▸ apply_mem_codomain hgf (zfNat_mem_omega i))
  have hbe (i : ℕ) : ∃ J ∈ N, ∃ w : Node, b i = ZFSet.pair J (nd w) := by
    obtain ⟨J, hJ, w, hw, h⟩ := ZFSet.mem_prod.mp (habm i).2
    obtain ⟨w, rfl⟩ := exists_node.mp ⟨w, hw, rfl⟩
    exact ⟨J, hJ, w, h⟩
  choose J hJN w hb using hbe
  obtain ⟨hJ0, hw0⟩ := ZFSet.pair_inj.mp ((hb 0).symm.trans hb0)
  replace hw0 := nd_injective hw0
  have hdata (i : ℕ) : ∃ S D, ZFSet.pair S D ∈ fusionTasks Q C Ω L N ∧
      ZFSet.pair (zfNat i) (ZFSet.pair S D) ∈ e := by
    have h1 := apply_mem_codomain hen.1 (zfNat_mem_omega i)
    obtain ⟨S, -, D, -, h2, -⟩ := (ZFSet.mem_sep.mp h1).2
    have h3 := pair_apply_mem (isFunction_of_isFunc hen.1)
      ((dom_eq_of_isFunc hen.1).symm ▸ zfNat_mem_omega i)
    exact ⟨S, D, h2 ▸ h1, h2 ▸ h3⟩
  -- Every state satisfies the requirements, and every step is made.
  have key (i : ℕ) (h1 : a i ∈ N) (h2 : Strong Q C Ω L (J i) (a i) (w i))
      (h3 : Meets C ℓ (treeAt Q.P (ord Q L i) (J i) (a i)) (w i)) :
      StepF (stepSet C Ω) oneStep initial (ZFSet.prod Ω ZFSet.omega) Q.P Q.le L (lineRel C ℓ) N e
        (zfNat i) (a i) (b i) (a (i + 1)) (b (i + 1)) := by
    refine hstep i ?_
    obtain ⟨S, D, hSD, hSe⟩ := hdata i
    obtain ⟨-, hS, hD, hS', hD'⟩ := (mem_fusionTasks h).mp hSD
    obtain ⟨p', hp', hp'p, hc', J', hJ', w', s, h4, h5, h6, h7, h8, h9, h10, h11⟩ :=
      exists_step A h hP hl hL hF hs hΩ h1 (habm i).1 (hJN i) h2 h3 hS hS' hD (hD' i)
    exact ⟨p', (h.le i _ _ hp'p).mem_left, _, ZFSet.pair_mem_prod.mpr ⟨hJ', nd_mem_omega w'⟩, J i,
      hJN i, _, nd_mem_omega (w i), hb i, J', hJ', _, nd_mem_omega w', rfl, ⟨hp', hp'p⟩,
      (strongF_iff h).mpr h4, h5, (meetF_iff (n := i + 1) h).mpr h6,
      ⟨mem_nodeRel.mpr ⟨h7, h8⟩, mem_nodeRel.mpr h9⟩, h10, S, hS, D, hD, hSe, hc', _,
      nd_mem_omega s, h11⟩
  have hinv (i : ℕ) : a i ∈ N ∧ Strong Q C Ω L (J i) (a i) (w i) ∧
      ZFSet.pair (a i) (nd (w i)) ∈ J i ∧ Meets C ℓ (treeAt Q.P (ord Q L i) (J i) (a i)) (w i) := by
    induction i with
    | zero =>
      rw [ha0, hJ0, hw0]
      exact ⟨hpN, hJ, hw, hm⟩
    | succ i ih =>
      obtain ⟨J₁, -, w₁, -, -, J₂, -, w₂, hw₂, h1, ⟨h2, -⟩, h3, h4, h5, -⟩ :=
        key i ih.1 ih.2.1 ih.2.2.2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hb (i + 1)).symm.trans h1)
      exact ⟨h2, (strongF_iff h).mp h3, h4, (meetF_iff (n := i + 1) h).mp h5⟩
  have hall (i : ℕ) : ZFSet.pair (zfNat i) (ZFSet.pair (a (i + 1)) (a i)) ∈ L ∧
      (w i).length < (w (i + 1)).length ∧
        Traces Q.P (lineRel C ℓ) (J (i + 1)) (nd (w (i + 1))) (J i) (nd (w i)) ∧
          ∀ S D, ZFSet.pair (zfNat i) (ZFSet.pair S D) ∈ e →
            (∃ c ∈ N, c ∈ D ∧ Q.Le (a (i + 1)) c) ∧
              ∃ s : Node, Traces Q.P (lineRel C ℓ) (J (i + 1)) (nd (w (i + 1))) S (nd s) := by
    obtain ⟨J₁, -, w₁, -, h0, J₂, -, w₂, -, h1, ⟨-, h2⟩, -, -, -, ⟨-, h3⟩, h4, S, -, D, -, h5, h6,
      v, hv, h7⟩ := key i (hinv i).1 (hinv i).2.1 (hinv i).2.2.2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hb i).symm.trans h0)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hb (i + 1)).symm.trans h1)
    refine ⟨h2, mem_nodeRel.mp h3, h4, fun S' D' h' ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hen.1).2 _ _ _ h5 h')
    obtain ⟨s, rfl⟩ := exists_node.mp ⟨v, hv, rfl⟩
    exact ⟨h6, s, h7⟩
  -- The sequence of the conditions belongs to the model.
  let f := ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ p ∈ Q.P, z = ZFSet.pair n p ∧
    ∃ y ∈ ZFSet.prod N ZFSet.omega, ZFSet.pair n (ZFSet.pair p y) ∈ g)
      (ZFSet.prod ZFSet.omega Q.P)
  have hf : f ∈ V := sep_mem_of_definable (by zfdef) (prod_mem hωV hPV)
  have hfi {i : ℕ} {p : ZFSet.{u}} : ZFSet.pair (zfNat i) p ∈ f ↔ p = a i := by
    rw [ZFSet.mem_sep]
    have hgi : ZFSet.pair (zfNat i) (ZFSet.pair (a i) (b i)) ∈ g := hab i ▸
      pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ zfNat_mem_omega i)
    constructor
    · rintro ⟨-, n, -, p', -, h1, y, -, h2⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hgf).2 _ _ _ h2 hgi)).1
    · rintro rfl
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, (habm i).1⟩, _, zfNat_mem_omega i, _,
        (habm i).1, rfl, _, (habm i).2, hgi⟩
  have hff : ZFSet.IsFunc ZFSet.omega Q.P f := by
    refine ⟨ZFSet.sep_subset, fun n hn ↦ ?_⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨a i, hfi.mpr rfl, fun y hy ↦ hfi.mp hy⟩
  refine ⟨f, hf, hff, a, J, w, fun i ↦ apply_eq_of_mem (isFunction_of_isFunc hff) (hfi.mpr rfl),
    ha0, hJ0, hw0, fun i ↦ ⟨(hinv i).1, (habm i).1⟩, fun i ↦ (hinv i).2.1, fun i ↦ (hinv i).2.2.1,
    fun i ↦ (hall i).1, fun i ↦ (hall i).2.1, fun i ↦ (hall i).2.2.1, fun S D hSD ↦ ?_⟩
  obtain ⟨n, hn, hne⟩ := hen.2 _ hSD
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
  exact ⟨i, (hall i).2.2.2 S D hne⟩

/-- The nodes of the tables given by the fusion of the conditions. -/
private theorem Run.reach {p J : ℕ → ZFSet.{u}} {w : ℕ → Node} {q : ZFSet.{u}}
    (R : Run Q C Ω L N ℓ p J w) (hq : ∀ i, Q.Le q (p i)) (k l : ℕ) :
    ∃ v, ZFSet.pair q (nd v) ∈ J k ∧ w k <+: v ∧ On C ℓ (w k).length v ∧ l ≤ v.length := by
  have hlen (i : ℕ) : i ≤ (w i).length := by
    induction i with
    | zero => exact Nat.zero_le _
    | succ i ih => have := R.long i; omega
  have key (d : ℕ) : ∀ u, ZFSet.pair q (nd u) ∈ J (k + d) → w (k + d) <+: u →
      On C ℓ (w (k + d)).length u → ∃ v, ZFSet.pair q (nd v) ∈ J k ∧ w k <+: v ∧
        On C ℓ (w k).length v ∧ u.length ≤ v.length := by
    induction d with
    | zero => exact fun u h1 h2 h3 ↦ ⟨u, h1, h2, h3, le_rfl⟩
    | succ d ih =>
      intro u h1 h2 h3
      obtain ⟨v, hv, h4, h5, h6⟩ := R.trace (k + d) q (hq 0).mem_left _ (nd_mem_omega u) h1
        (mem_nodeRel.mpr ⟨h2, h3⟩)
      obtain ⟨v, rfl⟩ := exists_node.mp ⟨v, hv, rfl⟩
      obtain ⟨h7, h8⟩ := mem_nodeRel.mp h5
      obtain ⟨v', h9, h10, h11, h12⟩ := ih v h4 h7 h8
      exact ⟨v', h9, h10, h11, (mem_nodeRel.mp h6).trans h12⟩
  obtain ⟨v, h1, h2, h3, h4⟩ := key l (w (k + l))
    ((R.strong _).down _ _ _ (.refl (R.mem _).2) (hq _) (R.node _)) List.prefix_rfl
    fun j x hj hx ↦ by
      have := (List.getElem?_eq_some_iff.mp hx).1
      omega
  exact ⟨v, h1, h2, h3, by have := hlen (k + l); omega⟩

/-- There are only finitely many nodes under a given one. -/
private theorem finite_under (s : Node) : {t | Under 0 t s}.Finite := by
  induction s using List.reverseRecOn with
  | nil =>
    refine (Set.finite_singleton []).subset fun t ht ↦ ?_
    exact List.length_eq_zero_iff.mp ht.1
  | append_singleton s y ih =>
    refine ((ih.prod (Set.finite_Iic y)).image fun p : Node × ℕ ↦ p.1 ++ [p.2]).subset fun t ht ↦ ?_
    obtain ⟨t, x, rfl⟩ : ∃ t' x, t = t' ++ [x] := by
      rcases List.eq_nil_or_concat' t with rfl | h
      · simpa using ht.1
      · exact h
    have h1 := ht.of_append
    refine ⟨(t, x), ⟨h1, (ht.2 t.length x y (Nat.zero_le _) (by simp) ?_).le⟩, rfl⟩
    rw [h1.1]
    simp

/-- If a tree has long nodes under nodes on the line above `s`, then it meets the line. -/
theorem exists_meets {T : Set Node} {s : Node}
    (h : ∀ l, ∃ v, s <+: v ∧ On C ℓ s.length v ∧ l ≤ v.length ∧ ∃ t ∈ T, Under 0 t v) :
    ∃ t, Meets C ℓ T t := by
  choose v h1 h2 h3 t h4 h5 using h
  have hmem (l : ℕ) : (t l).take s.length ∈ {t | Under 0 t s} := by
    obtain ⟨x, hx⟩ := h1 l
    have hl := (h5 l).1
    have hlv := (h1 l).length_le
    refine ⟨by simp; omega, fun j a b hj ha hb ↦ (h5 l).2 j a b hj ?_ ?_⟩
    · rw [List.getElem?_take] at ha
      split_ifs at ha with h
      exact ha
    · rw [← hx, List.getElem?_append_left (List.getElem?_eq_some_iff.mp hb).1, hb]
  -- One initial segment occurs for arbitrarily long nodes.
  obtain ⟨t₀, -, h0⟩ : ∃ t₀ ∈ {t | Under 0 t s}, ∀ l, ∃ l' ≥ l, (t l').take s.length = t₀ := by
    by_contra! hc
    choose! F hF using hc
    obtain ⟨m, hm⟩ := ((finite_under s).image F).bddAbove
    exact hF _ (hmem m) m (hm ⟨_, hmem m, rfl⟩) rfl
  refine ⟨t₀, fun l ↦ ?_⟩
  obtain ⟨l', hl', he⟩ := h0 l
  have hlv := (h1 l').length_le
  have hl0 : t₀.length = s.length := by
    rw [← he, List.length_take, (h5 l').1]
    omega
  refine ⟨t l', h4 l', he ▸ List.take_prefix _ _, by rw [(h5 l').1]; exact hl'.trans (h3 l'), ?_⟩
  rw [hl0]
  exact (h2 l').under (h5 l') (Nat.zero_le _)

/-! ### The theorem -/

variable {M : CTM.{u}} {B X : ZFSet.{u}}

/-- The submodel only needs the fusion orders. For a dense set in the submodel,
reflect the existence of a finite predense family, then use finiteness to bring
every member of the family into the submodel. -/
private theorem exists_trace_task (h : Fusing V Q L K I) (hm : Model V θ N)
    (hP : Q.P ∈ N) (hl : Q.le ∈ N) (hD : D ∈ N) (hden : Q.IsDense D) :
    ∃ U ∈ N, (∀ m : ℕ, ∀ r ∈ Q.P, ∃ d ∈ U, ZFSet.pair (zfNat m) (ZFSet.pair d r) ∈ L) ∧
      ∀ c ∈ N, c ∈ U → IsPredenseBelow Q (D ∩ N) c := by
  have hne : ∃ x, x ∈ N := ⟨_, hP⟩
  have hf := TreePoset.model_finSubsets_mem hm hP
  let R (c F : ZFSet.{u}) := (∀ a ∈ F, ∃ d ∈ D, ZFSet.pair a d ∈ Q.le) ∧
    ∀ v ∈ Q.P, ZFSet.pair v c ∈ Q.le → ∃ a ∈ F, ∃ w ∈ Q.P,
      ZFSet.pair w v ∈ Q.le ∧ ZFSet.pair w a ∈ Q.le
  refine ⟨ZFSet.sep (fun c ↦ ∃ F ∈ finSubsetsIn V Q.P, R c F) Q.P,
    sep_mem_model hm hP (by unfold R; bdef hne), ?_, ?_⟩
  · intro m r hr
    have hPV := Q.P_mem
    have hlV := Q.le_mem
    have hDV := hm.trans hD
    have hD' : ZFSet.sep (fun a ↦ ∃ d ∈ D, ZFSet.pair a d ∈ Q.le) Q.P ∈ V :=
      sep_mem_of_definable (by zfdef) hPV
    obtain ⟨q, hq, E, he, hE, hpre⟩ := h.fin _ hD' ZFSet.sep_subset (fun a ha b hb ↦ by
      obtain ⟨-, d, hd, had⟩ := ZFSet.mem_sep.mp ha
      exact ZFSet.mem_sep.mpr ⟨hb.mem_left, d, hd, hb.trans had⟩) r hr (fun a ha ↦ by
        obtain ⟨d, hd, hda⟩ := hden a ha.mem_left
        exact ⟨d, ZFSet.mem_sep.mpr ⟨hda.mem_left, d, hd, Q.le_refl d hda.mem_left⟩, hda⟩) m
    obtain ⟨F, hF, hFE⟩ := exists_mem_finSubsetsIn hPV he fun _ ha ↦
      (ZFSet.mem_sep.mp (hE _ ha).1).1
    refine ⟨q, ZFSet.mem_sep.mpr ⟨(h.le m _ _ hq).mem_left, F, hF,
      fun a ha ↦ (ZFSet.mem_sep.mp (hE a ((hFE a).mp ha)).1).2, ?_⟩, hq⟩
    intro v _ hv
    obtain ⟨a, ha, w, hw, hwa⟩ := hpre v hv
    exact ⟨a, (hFE a).mpr ha, w, hw.mem_left, hw, hwa⟩
  · intro c hc h v hv
    obtain ⟨F, hFN, hFR⟩ := hm.pick (sep_mem_model hm hf (R := R c) (by unfold R; bdef hne))
      (by obtain ⟨F, hF, h⟩ := (ZFSet.mem_sep.mp h).2; exact ⟨F, ZFSet.mem_sep.mpr ⟨hF, h⟩⟩)
    obtain ⟨hF, h1, h2⟩ := ZFSet.mem_sep.mp hFR
    obtain ⟨a, ha, w, hw, hwv, hwa⟩ := h2 v hv.mem_left hv
    have haN := hm.countable_subset hFN (isCountableIn_of_finite (hm.trans hFN)
      (finite_of_mem_finSubsetsIn Q.P_mem hF)) ha
    obtain ⟨d, hdN, hd⟩ := hm.pick (sep_mem_model hm hD (R := fun d ↦ ZFSet.pair a d ∈ Q.le)
      (by bdef hne)) (by
        obtain ⟨d, hd, had⟩ := h1 a ha
        exact ⟨d, ZFSet.mem_sep.mpr ⟨hd, had⟩⟩)
    obtain ⟨hd, had⟩ := ZFSet.mem_sep.mp hd
    exact ⟨d, ZFSet.mem_inter.mpr ⟨hd, hdN⟩, w, hw, hwv, (show Q.Le w a from hwa).trans had⟩

/-- Finite predense families and fusion suffice for preservation of lines. Only the
fusion orders have to be recoverable in the submodel. -/
theorem preservesLines_of_fusing_orders {Q : ForcingPoset M.carrier} (h : Fusing M.carrier Q L K I)
    (hN : ∀ θ N, ArithModel M.carrier θ N → Q.P ∈ N → Q.le ∈ N → X ∈ N →
      L ∈ N) : PreservesLines M.carrier Q C Ω B X := by
  intro θ N ℓ A hpow hP hl hC hΩ hB hX hℓ hF p hpN hp T hT w₀ hpos hmeet
  have hm := A.model
  have hL := hN θ N A hP hl hX
  have hst := hm.trans (A.stepSet_mem hC hΩ)
  have hO : lineRel C ℓ ∈ M.carrier := lineRel_mem hℓ.arith
  -- The first state is given by the forced table of `T`.
  have hS := strong_forced h hst (hm.trans hT) hpos
  have hTN : forced Q T w₀ ∈ N := forced_mem A hP hl hT
  obtain ⟨p₀, hp₀N, hp₀, hp₀p, w₁, h01, -, hon, hw₁, hm₁⟩ := reorder (le' := ord Q L 0) A hF
    hℓ.steep (h.preord 0) hP hl (ord_mem A hl hL 0) hT hTN hpN hpos hmeet
    (fun a ha w hap hw h ↦ subset_forced hpos hap hw h) (fun a _ ha ↦ hS.posTable h ha 0) 0
  have hp₀p : Q.Le p₀ p := hp₀p
  obtain ⟨f, hf, hff, p', J, w, hfp, hp0, hJ0, hw0, R⟩ := exists_run A h hP hl hL hC hΩ hF hℓ.steep
    hO ⟨_, hℓ.idx 0⟩ hp₀N hp₀ hTN (hS.mono hp₀p h01) (subset_forced hpos hp₀p h01 hw₁) hm₁
  obtain ⟨q, hq, hqf⟩ := h.fuse f hf hff fun n ↦ by
    rw [hfp, hfp]
    exact R.le n
  have hqp (i : ℕ) : Q.Le q (p' i) := h.le i _ _ (hfp i ▸ hqf i)
  refine ⟨q, (hqp 0).trans (hp0 ▸ hp₀p), ⟨hq, fun D hD hs hden v hv ↦ ?_⟩, fun G hG hqG ↦
    ⟨fast_of_fullTables A hpow hP hl hC hΩ hG fun U hU hfull ↦ ?_, fun l ↦ ?_⟩⟩
  · -- Generic over the submodel.
    obtain ⟨U, hU, hfull, htrace⟩ := exists_trace_task h hm hP hl hD hden
    obtain ⟨_, ⟨c, hcN, hcD, hc⟩, -⟩ := R.task _ _ (full_mem_fusionTasks A h hP hU hfull)
    exact htrace c hcN hcD v (hv.trans ((hqp _).trans hc))
  · -- The tables in the submodel.
    have hUV := hm.trans hU
    have hUs := strong_forced h hst hUV hfull.table
    have hUN : forced Q U [] ∈ N := forced_mem A hP hl hU
    have ht : ZFSet.pair (forced Q U []) Q.P ∈ fusionTasks Q C Ω L N := by
      refine (mem_fusionTasks h).mpr ⟨elemSubmodel_pair_mem hm.mem hm.regular hm.omega
        hm.elem.2.2 hUN hP, hUN, hP, fun r hr ↦ ⟨hUs.mono (Q.le_one r hr) List.prefix_rfl,
          mem_forced.mpr ⟨hr, fun a ha ↦ ?_⟩⟩, fun m r hr ↦ ⟨r, hr, h.refl m r hr⟩⟩
      obtain ⟨a', h1, h2⟩ := hfull.root a ha.mem_left
      exact ⟨a', h1, [], List.prefix_rfl, .refl _ _, h2⟩
    obtain ⟨i, -, s, htr⟩ := R.task _ _ ht
    refine exists_meets (s := s) fun l ↦ ?_
    obtain ⟨v, h1, h2, h3, h4⟩ := R.reach hqp (i + 1) l
    obtain ⟨v', hv', h5, h6, h7⟩ := htr q hq _ (nd_mem_omega v) h1 (mem_nodeRel.mpr ⟨h2, h3⟩)
    obtain ⟨v', rfl⟩ := exists_node.mp ⟨v', hv', rfl⟩
    obtain ⟨h8, h9⟩ := mem_nodeRel.mp h6
    obtain ⟨t, ht, -, h10⟩ := exists_mem_genTree hG hUV hqG h5
    exact ⟨v', h8, h9, h4.trans (mem_nodeRel.mp h7), t, ht, h10⟩
  · -- The given table.
    obtain ⟨v, h1, h2, h3, h4⟩ := R.reach hqp 0 l
    rw [hJ0] at h1
    rw [hw0] at h2 h3
    obtain ⟨t, ht, h5, h6⟩ := exists_mem_genTree hG (hm.trans hT) hqG h1
    exact ⟨t, ht, h5, h6.1 ▸ h4, (hon.glue h3 h2 (.refl _ v)).under h6 le_rfl⟩

/-- **Forcings with fusion** and finitely many pieces have the one-step preservation property for
lines. -/
theorem preservesLines_of_fusing {Q : ForcingPoset M.carrier} (h : Fusing M.carrier Q L K I)
    (hN : ∀ θ N, ArithModel M.carrier θ N → Q.P ∈ N → Q.le ∈ N → X ∈ N →
      L ∈ N ∧ K ∈ N ∧ I ∈ N ∧ ∀ t ∈ I, t ∈ N) : PreservesLines M.carrier Q C Ω B X :=
  preservesLines_of_fusing_orders h fun θ N A hP hl hX ↦ (hN θ N A hP hl hX).1

end TopologyByExample.Forcing.PartitionTight
