/-
Copyright (c) 2026 Vadim. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vadim
-/
module

public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.SetTheory.Cardinal.Order
public import Mathlib.Logic.Equiv.List
public import Mathlib.Data.Fintype.EquivFin

/-!
# Homogeneous compact extensions of zero-dimensional compacta

Fix a point p of a zero-dimensional compact Hausdorff space K and well-order
the clopen sets avoiding p. A compact subspace of a power of K is specified by
unary clopen restrictions and binary first-difference restrictions. Finite
exception lists allow the remaining coordinates to be reindexed after a root
coordinate is fixed. Each root exhibits the compact subspace as K times itself,
and every point has a root of value p. A countable tower of products of these
pointed splitting spaces then yields a homogeneous compact extension.

The mathematical construction and Lean formalization were developed by ChatGPT
(OpenAI's GPT-6.3 Astra and GPT-6.2 models) under the direction of Vadim.
-/

open Set Function Filter Topology TopologicalSpace
noncomputable section
namespace TopologyByExample.HomogeneousExtension

attribute [local instance] Classical.propDecidable

variable {ι K : Type}
section Branch
variable [LinearOrder ι]

/-- The branches first differ at i. -/
def Diff (s t : ι → Bool) (i : ι) : Prop :=
  (∀ j < i, s j = t j) ∧ s i ≠ t i

theorem diff_unique {s t : ι → Bool} {i j : ι} (hi : Diff s t i) (hj : Diff s t j) :
    i = j := by
  rcases lt_trichotomy i j with h | h | h
  · exact (hi.2 (hj.1 i h)).elim
  · exact h
  · exact (hj.2 (hi.1 j h)).elim

theorem diff_symm {s t : ι → Bool} {i : ι} : Diff s t i ↔ Diff t s i :=
  ⟨fun h => ⟨fun j hj => (h.1 j hj).symm, Ne.symm h.2⟩,
   fun h => ⟨fun j hj => (h.1 j hj).symm, Ne.symm h.2⟩⟩

variable [WellFoundedLT ι] in
/-- A branch avoiding every clopen test. -/
theorem branch_hit (C : ι → Set K) (x : (ι → Bool) → K)
    (h : ∀ s t i, Diff s t i → x s ∉ C i ∨ x t ∉ C i) :
    ∃ s, ∀ i, x s ∉ C i := by
  classical
  let step (i : ι) (b : ∀ j, j < i → Bool) : Bool :=
    if ∃ t : ι → Bool, (∀ j (hj : j < i), t j = b j hj) ∧
      t i = false ∧ x t ∈ C i then true else false
  let s : ι → Bool := wellFounded_lt.fix step
  have hs (i : ι) : s i = step i (fun j _ => s j) := wellFounded_lt.fix_eq step i
  refine ⟨s, fun i hi => ?_⟩
  by_cases he : ∃ t : ι → Bool, (∀ j (hj : j < i), t j = s j) ∧
      t i = false ∧ x t ∈ C i
  · obtain ⟨t, ht, hbit, hmem⟩ := he
    have sb : s i = true := by
      rw [hs i]
      simp [step, show ∃ t : ι → Bool, (∀ j (hj : j < i), t j = s j) ∧
        t i = false ∧ x t ∈ C i from ⟨t, ht, hbit, hmem⟩]
    have hd : Diff t s i := ⟨ht, by simp [hbit, sb]⟩
    exact (h t s i hd).elim (fun hn => hn hmem) (fun hn => hn hi)
  · have sb : s i = false := by rw [hs i]; simp [step, he]
    exact he ⟨s, fun _ _ => rfl, sb, hi⟩

end Branch

/-- Finite well-founded exception terms. -/
inductive Row (ι : Type) where
  | node (branch : ι → Bool) (ban : Finset ι) (copy : ℕ) (except : List (Row ι))

namespace Row
def branch : Row ι → (ι → Bool) | .node s _ _ _ => s
def ban : Row ι → Finset ι | .node _ S _ _ => S
def copy : Row ι → Nat | .node _ _ n _ => n
def exceptions : Row ι → List (Row ι) | .node _ _ _ F => F

def root (s : ι → Bool) : Row ι := .node s ∅ 0 []

/-- Mask recording occurrences of a distinguished row. -/
def mask (r : Row ι) (F : List (Row ι)) : List Bool :=
  F.map fun u => decide (u = r)

/-- Remove all occurrences of the distinguished row. -/
def remaining (r : Row ι) (F : List (Row ι)) : List (Row ι) :=
  F.filter fun u => decide (u ≠ r)

def restore (r : Row ι) : List Bool → List (Row ι) → List (Row ι)
  | [], _ => []
  | true :: m, F => r :: restore r m F
  | false :: _, [] => []
  | false :: m, u :: F => u :: restore r m F

@[simp] theorem mask_true_mem (r : Row ι) (F : List (Row ι)) :
    true ∈ mask r F ↔ r ∈ F := by simp [mask]

theorem mask_count (r : Row ι) (F : List (Row ι)) :
    (mask r F).count false = (remaining r F).length := by
  induction F with
  | nil => simp [mask, remaining]
  | cons u F ih =>
    by_cases h : u = r <;> simp [mask, remaining, h] at ih ⊢ <;> omega

theorem restore_mask (r : Row ι) (F : List (Row ι)) :
    restore r (mask r F) (remaining r F) = F := by
  induction F with
  | nil => rfl
  | cons u F ih =>
    by_cases h : u = r
    · subst u; simpa [mask, remaining, restore] using congrArg (List.cons r) ih
    · simpa [mask, remaining, h, restore] using congrArg (List.cons u) ih

theorem restore_spec (r : Row ι) (m : List Bool) (F : List (Row ι))
    (hlen : m.count false = F.length) (hF : r ∉ F) :
    mask r (restore r m F) = m ∧ remaining r (restore r m F) = F := by
  induction m generalizing F with
  | nil =>
    cases F with
    | nil => exact ⟨rfl, rfl⟩
    | cons u F => simp at hlen
  | cons b m ih =>
    cases b
    · cases F with
      | nil => simp at hlen
      | cons u F =>
        have hu : u ≠ r := fun e => hF (by simp [e])
        obtain ⟨h1,h2⟩ := ih F (by simpa [List.count_cons] using hlen)
          (fun hr => hF (List.mem_cons_of_mem _ hr))
        simp [mask, remaining] at h1 h2
        constructor <;> simp [restore, mask, remaining, hu, h1, h2]
    · obtain ⟨h1,h2⟩ := ih F (by simpa [List.count_cons] using hlen) hF
      simp [mask, remaining] at h1 h2
      constructor <;> simp [restore, mask, remaining, h1, h2]


@[simp] theorem mem_remaining (r u : Row ι) (F : List (Row ι)) :
    u ∈ remaining r F ↔ u ∈ F ∧ u ≠ r := by simp [remaining]

def addBan (A S : Finset ι) (m : List Bool) : Finset ι :=
  if true ∈ m then S else S ∪ A

/-- Data for all terms with a given resulting label and list length. -/
def Code (a s : ι → Bool) (A R : Finset ι) (k : ℕ) :=
  {t : Finset ι × ℕ × List Bool //
    addBan A t.1 t.2.2 = R ∧ t.2.2.count false = k ∧
    (s ≠ a ∨ t.1 ≠ ∅ ∨ t.2.1 ≠ 0 ∨ t.2.2 ≠ [])}

instance (a s : ι → Bool) (A R : Finset ι) (k : ℕ) : Countable (Code a s A R k) := by
  let f (t : Code a s A R k) : (↑R.powerset : Type) × ℕ × List Bool :=
    (⟨t.val.1, Finset.mem_powerset.mpr (by
      have h := t.property.1
      unfold addBan at h
      split at h
      · rw [h]
      · intro i hi
        have hh : i ∈ t.val.1 ∪ A := Finset.mem_union_left A hi
        simpa only [h] using hh)⟩, t.val.2)
  exact Function.Injective.countable (f := f) (by
    intro x y h
    apply Subtype.ext
    exact Prod.ext (congrArg (fun z => z.1.val) h)
      (congrArg (fun z : (↑R.powerset : Type) × ℕ × List Bool => z.2) h))

instance (a s : ι → Bool) (A R : Finset ι) (k : ℕ) : Infinite (Code a s A R k) := by
  let f (n : ℕ) : Code a s A R k :=
    ⟨(R, n, true :: List.replicate k false), by
      simp [addBan]⟩
  exact Infinite.of_injective f (fun _ _ h => congrArg (fun x => x.val.2.1) h)

def code (a s : ι → Bool) (A R : Finset ι) (k : ℕ) : Code a s A R k ≃ ℕ :=
  nonempty_equiv_of_countable.some

variable [LinearOrder ι] in
/-- Restricting a coordinate adds at most one forbidden clopen label. -/
def extra (C : ι → Set K) (a s : ι → Bool) (z : K) : Finset ι :=
  (show {i | Diff s a i ∧ z ∈ C i}.Finite from
    Set.Subsingleton.finite (fun _ hi _ hj => diff_unique hi.1 hj.1)).toFinset

variable [LinearOrder ι] in
@[simp] theorem mem_extra (C : ι → Set K) (a s : ι → Bool) (z : K) (i : ι) :
    i ∈ extra C a s z ↔ Diff s a i ∧ z ∈ C i := by simp [extra]



variable (a : ι → Bool) (A : (ι → Bool) → Finset ι)


def makeCode (s : ι → Bool) (S : Finset ι) (n : Nat) (F : List (Row ι))
    (h : node s S n F ≠ root a) :
    Code a s (A s) (addBan (A s) S (mask (root a) F)) (remaining (root a) F).length :=
  ⟨(S,n,mask (root a) F), rfl, mask_count _ _, by
    by_contra hn
    push Not at hn
    obtain ⟨hs,hS,hn,hm⟩ := hn
    have hF : F = [] := by simpa [mask] using hm
    exact h (by change S = ∅ at hS; change n = 0 at hn; simp [root,hs,hS,hn,hF])⟩

/-- Reindex the remaining terms after removal of a root. -/
def encode : Row ι → Row ι
  | .node s S n F =>
    if h : .node s S n F = root a then root a else
    let m := mask (root a) F
    let R := addBan (A s) S m
    .node s R (code a s (A s) R (remaining (root a) F).length (makeCode a A s S n F h))
      ((remaining (root a) F).attach.map fun u => encode u.val)
termination_by u => sizeOf u
decreasing_by
  have hlt := List.sizeOf_lt_of_mem ((mem_remaining _ _ _).mp u.property).1
  simp_wf
  omega

theorem encode_node (s : ι → Bool) (S : Finset ι) (n : Nat) (F : List (Row ι))
    (h : node s S n F ≠ root a) :
    encode a A (.node s S n F) =
      .node s (addBan (A s) S (mask (root a) F))
        (code a s (A s) (addBan (A s) S (mask (root a) F)) (remaining (root a) F).length
          (makeCode a A s S n F h))
        ((remaining (root a) F).map (encode a A)) := by
  rw [encode]
  simp only [dite_eq_right h, List.attach_map_val]

/-- Decode all rows, re-inserting the distinguished root as indicated by the mask. -/
def decode : Row ι → Row ι
  | .node s R n G =>
    let t := (code a s (A s) R G.length).symm n
    .node s t.val.1 t.val.2.1
      (restore (root a) t.val.2.2 (G.attach.map fun u => decode u.val))
termination_by u => sizeOf u
decreasing_by
  have hlt := List.sizeOf_lt_of_mem u.property
  simp_wf
  omega

theorem decode_node (s : ι → Bool) (R : Finset ι) (n : Nat) (G : List (Row ι)) :
    decode a A (.node s R n G) =
      let t := (code a s (A s) R G.length).symm n
      .node s t.val.1 t.val.2.1 (restore (root a) t.val.2.2 (G.map (decode a A))) := by
  rw [decode]
  simp only [List.attach_map_val]



theorem restore_nil_imp (r : Row ι) (m : List Bool) (F : List (Row ι))
    (hl : m.count false = F.length) (h : restore r m F = []) : m = [] := by
  cases m with
  | nil => rfl
  | cons b m =>
    cases b
    · cases F <;> simp [restore] at h hl
    · simp [restore] at h

theorem decode_ne_root (u : Row ι) : decode a A u ≠ root a := by
  cases u with
  | node s R n G =>
    rw [decode_node]
    intro h
    dsimp [root] at h
    obtain ⟨hs,hS,hn,hF⟩ := node.inj h
    let t := (code a s (A s) R G.length).symm n
    change restore (root a) t.val.2.2 (G.map (decode a A)) = [] at hF
    have hm := restore_nil_imp _ _ _ (by rw [List.length_map]; exact t.property.2.1) hF
    rcases t.property.2.2 with h' | h' | h' | h'
    · exact h' hs
    · exact h' hS
    · exact h' hn
    · exact h' hm

theorem decode_node_of_length (s : ι → Bool) (R : Finset ι) (n : Nat)
    (G : List (Row ι)) (k : Nat) (hk : G.length = k) :
    decode a A (.node s R n G) =
      let t := (code a s (A s) R k).symm n
      .node s t.val.1 t.val.2.1 (restore (root a) t.val.2.2 (G.map (decode a A))) := by
  subst k
  exact decode_node a A s R n G

theorem code_congr {s : ι → Bool} {R R' : Finset ι} {k k' : ℕ}
    (v : Code a s (A s) R k) (w : Code a s (A s) R' k')
    (hR : R = R') (hk : k = k') (hv : v.val = w.val) :
    code a s (A s) R k v = code a s (A s) R' k' w := by
  subst R'; subst k'
  rw [show v = w from Subtype.ext hv]

theorem decode_encode (u : Row ι) (hu : u ≠ root a) :
    decode a A (encode a A u) = u := by
  revert hu
  refine (measure sizeOf).wf.induction
    (C := fun v => v ≠ root a → decode a A (encode a A v) = v) u ?_
  intro u ih hu
  cases u with
    | node s S n F =>
      rw [encode_node a A s S n F hu, decode_node_of_length a A _ _ _ _ _ (List.length_map _)]
      dsimp only
      rw [Equiv.symm_apply_apply]
      dsimp [makeCode]
      rw [List.map_map]
      have hm : List.map (decode a A ∘ encode a A) (remaining (root a) F) =
          remaining (root a) F := by
        conv_rhs => rw [← List.map_id (remaining (root a) F)]
        apply List.map_inj_left.mpr
        intro v hv
        have hv' := (mem_remaining _ _ _).mp hv
        apply ih v _ hv'.2
        have hh := List.sizeOf_lt_of_mem hv'.1
        change sizeOf v < sizeOf (node _ _ _ _)
        simp only [Row.node.sizeOf_spec]
        omega
      rw [hm, restore_mask]

theorem encode_decode (u : Row ι) : encode a A (decode a A u) = u := by
  refine (measure sizeOf).wf.induction (C := fun v => encode a A (decode a A v) = v) u ?_
  intro u ih
  cases u with
    | node s R n G =>
      let t := (code a s (A s) R G.length).symm n
      let F := restore (root a) t.val.2.2 (G.map (decode a A))
      have hd : decode a A (.node s R n G) = .node s t.val.1 t.val.2.1 F := decode_node a A s R n G
      have hn : node s t.val.1 t.val.2.1 F ≠ root a := hd ▸ decode_ne_root a A (.node s R n G)
      have hspec : mask (root a) F = t.val.2.2 ∧
          remaining (root a) F = G.map (decode a A) := by
        apply restore_spec
        · rw [List.length_map]; exact t.property.2.1
        · intro h
          obtain ⟨v,_,hv⟩ := List.mem_map.mp h
          exact decode_ne_root a A v hv
      have hmap : (G.map (decode a A)).map (encode a A) = G := by
        rw [List.map_map]
        conv_rhs => rw [← List.map_id G]
        apply List.map_inj_left.mpr
        intro v hv
        apply ih v
        have hh := List.sizeOf_lt_of_mem hv
        change sizeOf v < sizeOf (node _ _ _ _)
        simp only [Row.node.sizeOf_spec]
        omega
      rw [hd, encode_node a A s _ _ F hn]
      have hR : addBan (A s) t.val.1 (mask (root a) F) = R := hspec.1 ▸ t.property.1
      have hk : (remaining (root a) F).length = G.length := by rw [hspec.2,List.length_map]
      have hnum : code a s (A s) (addBan (A s) t.val.1 (mask (root a) F))
          (remaining (root a) F).length (makeCode a A s _ _ F hn) = n := by
        calc
          _ = code a s (A s) R G.length t :=
            code_congr a A _ _ hR hk (by simp only [makeCode, hspec.1])
          _ = n := Equiv.apply_symm_apply _ _
      rw [hnum, hR, hspec.2, hmap]

/-- The reindexing is a bijection from the complement of the root. -/
def reindex : {u : Row ι // u ≠ root a} ≃ Row ι where
  toFun u := encode a A u.val
  invFun v := ⟨decode a A v, decode_ne_root a A v⟩
  left_inv u := Subtype.ext (decode_encode a A u.val u.property)
  right_inv := encode_decode a A



theorem encode_branch {u : Row ι} (hu : u ≠ root a) :
    (encode a A u).branch = u.branch := by
  cases u with
  | node s S n F => rw [encode_node a A s S n F hu]; rfl

theorem encode_ban {u : Row ι} (hu : u ≠ root a) :
    (encode a A u).ban = addBan (A u.branch) u.ban (mask (root a) u.exceptions) := by
  cases u with
  | node s S n F => rw [encode_node a A s S n F hu]; rfl

theorem encode_exceptions {u : Row ι} (hu : u ≠ root a) :
    (encode a A u).exceptions = (remaining (root a) u.exceptions).map (encode a A) := by
  cases u with
  | node s S n F => rw [encode_node a A s S n F hu]; rfl

theorem encode_mem {u v : Row ι} (hu : u ≠ root a) (hv : v ≠ root a) :
    encode a A v ∈ (encode a A u).exceptions ↔ v ∈ u.exceptions := by
  rw [encode_exceptions a A hu]
  constructor
  · intro h
    obtain ⟨w, hw, he⟩ := List.mem_map.mp h
    obtain ⟨hm, hn⟩ := (mem_remaining _ _ _).mp hw
    have hh : w = v := by
      simpa only [decode_encode a A w hn, decode_encode a A v hv] using
        congrArg (decode a A) he
    exact hh ▸ hm
  · intro h
    exact List.mem_map.mpr ⟨v, (mem_remaining _ _ _).mpr ⟨h,hv⟩, rfl⟩

variable [LinearOrder ι] in
/-- Local constancy of an additional forbidden label. -/
theorem extra_eventually [TopologicalSpace K] (C : ι → Set K)
    (hC : ∀ i, IsClopen (C i)) (s : ι → Bool) (z : K) :
    ∀ᶠ w in 𝓝 z, extra C a s w = extra C a s z := by
  by_cases h : ∃ i, Diff s a i
  · obtain ⟨i, hi⟩ := h
    by_cases hz : z ∈ C i
    · filter_upwards [(hC i).2.mem_nhds hz] with w hw
      ext j
      simp only [mem_extra]
      by_cases hj : Diff s a j
      · have he := diff_unique hj hi
        subst j
        simp [hi, hw, hz]
      · simp [hj]
    · filter_upwards [(hC i).1.isOpen_compl.mem_nhds hz] with w hw
      ext j
      simp only [mem_extra]
      by_cases hj : Diff s a j
      · have he := diff_unique hj hi
        subst j
        exact ⟨fun h => (hw h.2).elim, fun h => (hz h.2).elim⟩
      · simp [hj]
  · filter_upwards [] with w
    ext j
    have hj : ¬ Diff s a j := fun e => h ⟨j,e⟩
    simp [mem_extra, hj]

theorem encode_node_congr (B : (ι → Bool) → Finset ι) (s : ι → Bool) (S : Finset ι)
    (n : Nat) (F : List (Row ι)) (hu : node s S n F ≠ root a)
    (hA : A s = B s)
    (hG : (remaining (root a) F).map (encode a A) =
      (remaining (root a) F).map (encode a B)) :
    encode a A (node s S n F) = encode a B (node s S n F) := by
  rw [encode_node a A s S n F hu, encode_node a B s S n F hu, hG]
  have hh : ∀ (U V : Finset ι), U = V →
      (code a s U (addBan U S (mask (root a) F)) (remaining (root a) F).length)
        ⟨(S,n,mask (root a) F), rfl, (makeCode a A s S n F hu).property.2⟩ =
      (code a s V (addBan V S (mask (root a) F)) (remaining (root a) F).length)
        ⟨(S,n,mask (root a) F), rfl, (makeCode a A s S n F hu).property.2⟩ := by
    intro U V h
    subst V
    rfl
  exact congrArg₂ (fun R k => node s R k ((remaining (root a) F).map (encode a B)))
    (congrArg (fun U => addBan U S (mask (root a) F)) hA) (hh _ _ hA)

variable [LinearOrder ι] in
/-- Every reindexed coordinate depends locally constantly on the fixed value. -/
theorem encode_eventually [TopologicalSpace K] (C : ι → Set K)
    (hC : ∀ i, IsClopen (C i)) (z : K) (u : Row ι) :
    ∀ᶠ w in 𝓝 z, encode a (fun s => extra C a s w) u =
        encode a (fun s => extra C a s z) u := by
  refine (measure sizeOf).wf.induction (C := fun u => ∀ᶠ w in 𝓝 z,
    encode a (fun s => extra C a s w) u = encode a (fun s => extra C a s z) u) u ?_
  intro u ih
  cases u with
  | node s S n F =>
    by_cases hu : node s S n F = root a
    · filter_upwards [] with w
      rw [hu]
      simp [root, encode]
    · have hF : ∀ v ∈ remaining (root a) F, ∀ᶠ w in 𝓝 z,
          encode a (fun s => extra C a s w) v = encode a (fun s => extra C a s z) v := by
        intro v hv
        apply ih v
        have hh := List.sizeOf_lt_of_mem ((mem_remaining _ _ _).mp hv).1
        change sizeOf v < sizeOf (node s S n F)
        simp only [Row.node.sizeOf_spec]
        omega
      have hG : ∀ᶠ w in 𝓝 z, ∀ v ∈ remaining (root a) F,
          encode a (fun s => extra C a s w) v = encode a (fun s => extra C a s z) v := by
        generalize hL : remaining (root a) F = L at *
        clear hL
        induction L with
        | nil => simp
        | cons v L ih =>
          have h1 := hF v (by simp)
          have h2 := ih (fun v hv => hF v (by simp [hv]))
          filter_upwards [h1,h2] with w hw1 hw2
          intro b hb
          rcases List.mem_cons.mp hb with rfl | hb
          · exact hw1
          · exact hw2 b hb
      filter_upwards [extra_eventually a C hC s z, hG] with w hw hg
      exact encode_node_congr a _ _ s S n F hu hw (List.map_inj_left.mpr hg)

end Row


section Space

variable [LinearOrder ι]

variable (C : ι → Set K)

def Valid (d : Row ι → K) : Prop :=
  (∀ u i, i ∈ u.ban → d u ∉ C i) ∧
  (∀ u v i, Diff u.branch v.branch i → v ∉ u.exceptions → u ∉ v.exceptions →
    d u ∉ C i ∨ d v ∉ C i)

def Space := {d : Row ι → K // Valid C d}

instance [TopologicalSpace K] : TopologicalSpace (Space C) :=
  inferInstanceAs (TopologicalSpace {d : Row ι → K // Valid C d})

instance [TopologicalSpace K] [T2Space K] : T2Space (Space C) :=
  inferInstanceAs (T2Space {d : Row ι → K // Valid C d})

theorem valid_closed [TopologicalSpace K] (hC : ∀ i, IsClopen (C i)) :
    IsClosed {d : Row ι → K | Valid C d} := by
  let U (u : Row ι) (i : ι) : Set (Row ι → K) := (fun d => d u) ⁻¹' (C i)ᶜ
  have hU (u : Row ι) (i : ι) : IsClosed (U u i) :=
    (hC i).2.isClosed_compl.preimage (continuous_apply u)
  have heq : {d : Row ι → K | Valid C d} =
    (⋂ u, ⋂ i, ⋂ (_ : i ∈ u.ban), U u i) ∩
    (⋂ u, ⋂ v, ⋂ i, ⋂ (_ : Diff u.branch v.branch i),
      ⋂ (_ : v ∉ u.exceptions), ⋂ (_ : u ∉ v.exceptions), U u i ∪ U v i) := by
    ext d
    simp [Valid, U]
  rw [heq]
  exact (isClosed_iInter fun u => isClosed_iInter fun i => isClosed_iInter fun _ => hU u i).inter
    (isClosed_iInter fun u => isClosed_iInter fun v => isClosed_iInter fun i =>
      isClosed_iInter fun _ => isClosed_iInter fun _ => isClosed_iInter fun _ =>
        (hU u i).union (hU v i))

theorem space_compact [TopologicalSpace K] [CompactSpace K] (hC : ∀ i, IsClopen (C i)) :
    CompactSpace (Space C) :=
  isCompact_iff_compactSpace.mp (valid_closed C hC).isCompact

def constantPoint (p : K) (hp : ∀ i, p ∉ C i) : Space C :=
  ⟨fun _ => p, ⟨fun _ i _ => hp i, fun _ _ i _ _ _ => Or.inl (hp i)⟩⟩

variable [WellFoundedLT ι] in
theorem root_hit (p : K) (hcover : ∀ x : K, (∀ i, x ∉ C i) → x = p) (d : Space C) :
    ∃ a, d.val (Row.root a) = p := by
  obtain ⟨a, ha⟩ := branch_hit C (fun s => d.val (Row.root s)) (by
    intro s t i h
    exact d.property.2 (Row.root s) (Row.root t) i h (by simp [Row.root, Row.exceptions])
      (by simp [Row.root, Row.exceptions]))
  exact ⟨a, hcover _ ha⟩

open Row

variable (a : ι → Bool)

def labels (z : K) (s : ι → Bool) : Finset ι := extra C a s z

def splitFun (z : K) (d : Row ι → K) (u : Row ι) : K :=
  if u = root a then z else d (encode a (labels C a z) u)

theorem split_valid (z : K) (d : Space C) : Valid C (splitFun C a z d.val) := by
  let A := labels C a z
  have hban (u : Row ι) (hu : u ≠ root a) (i : ι) (hi : i ∈ u.ban) :
      i ∈ (encode a A u).ban := by
    rw [encode_ban a A hu]
    unfold addBan
    split
    · exact hi
    · exact Finset.mem_union_left _ hi
  have hcross (v : Row ι) (hv : v ≠ root a) (i : ι)
      (hd : Diff v.branch a i) (hr : root a ∉ v.exceptions) (hz : z ∈ C i) :
      splitFun C a z d.val v ∉ C i := by
    have hm : i ∈ A v.branch := (mem_extra _ _ _ _ _).mpr ⟨hd,hz⟩
    have hb : i ∈ (encode a A v).ban := by
      rw [encode_ban a A hv, addBan, ite_eq_right (fun h => hr ((mask_true_mem _ _).mp h))]
      exact Finset.mem_union_right _ hm
    simpa only [splitFun, ite_eq_right hv] using d.property.1 _ i hb
  constructor
  · intro u i hi
    by_cases hu : u = root a
    · simp [hu, root, ban] at hi
    · simpa only [splitFun, ite_eq_right hu] using d.property.1 _ i (hban u hu i hi)
  · intro u v i hd huv hvu
    by_cases hu : u = root a
    · subst u
      have hv : v ≠ root a := fun e => hd.2 (by rw [e])
      by_cases hz : z ∈ C i
      · exact Or.inr (hcross v hv i (diff_symm.mp hd) hvu hz)
      · exact Or.inl (by simpa [splitFun] using hz)
    · by_cases hv : v = root a
      · subst v
        by_cases hz : z ∈ C i
        · exact Or.inl (hcross u hu i hd huv hz)
        · exact Or.inr (by simpa [splitFun] using hz)
      · have h := d.property.2 (encode a A u) (encode a A v) i
          (by simpa only [encode_branch a A hu, encode_branch a A hv] using hd)
          (fun h => huv ((encode_mem a A hu hv).mp h))
          (fun h => hvu ((encode_mem a A hv hu).mp h))
        simpa only [splitFun, ite_eq_right hu, ite_eq_right hv] using h

def splitMap (x : K × Space C) : Space C :=
  ⟨splitFun C a x.1 x.2.val, split_valid C a x.1 x.2⟩

theorem splitMap_root (x : K × Space C) : (splitMap C a x).val (root a) = x.1 := by
  simp [splitMap, splitFun]

def unsplitFun (d : Space C) (v : Row ι) : K :=
  d.val (decode a (labels C a (d.val (root a))) v)

theorem unsplit_valid (d : Space C) : Valid C (unsplitFun C a d) := by
  let z := d.val (root a)
  let A := labels C a z
  have hlabel (v : Row ι) : (encode a A (decode a A v)).ban =
      addBan (A (decode a A v).branch) (decode a A v).ban
        (mask (root a) (decode a A v).exceptions) :=
    encode_ban a A (decode_ne_root a A v)
  constructor
  · intro v i hi
    have hv := hlabel v
    rw [encode_decode] at hv
    by_cases hr : root a ∈ (decode a A v).exceptions
    · rw [addBan, ite_eq_left ((mask_true_mem _ _).mpr hr)] at hv
      exact d.property.1 _ i (hv ▸ hi)
    · rw [addBan, ite_eq_right (fun h => hr ((mask_true_mem _ _).mp h))] at hv
      have hh : i ∈ (decode a A v).ban ∨ i ∈ A (decode a A v).branch := by
        rw [hv, Finset.mem_union] at hi
        exact hi
      rcases hh with hh | hh
      · exact d.property.1 _ i hh
      · obtain ⟨hd,hz⟩ := (mem_extra _ _ _ _ _).mp hh
        exact (d.property.2 (decode a A v) (root a) i hd hr
          (by simp [root,exceptions])).resolve_right (fun h => h hz)
  · intro u v i hd huv hvu
    have hb (w : Row ι) : (decode a A w).branch = w.branch := by
      simpa only [encode_decode] using (encode_branch a A (decode_ne_root a A w)).symm
    exact d.property.2 (decode a A u) (decode a A v) i
      (by rw [hb u, hb v]; exact hd)
      (fun h => huv (by simpa only [encode_decode] using
        (encode_mem a A (decode_ne_root a A u) (decode_ne_root a A v)).mpr h))
      (fun h => hvu (by simpa only [encode_decode] using
        (encode_mem a A (decode_ne_root a A v) (decode_ne_root a A u)).mpr h))

def splitEquiv : K × Space C ≃ Space C where
  toFun := splitMap C a
  invFun d := (d.val (root a), ⟨unsplitFun C a d, unsplit_valid C a d⟩)
  left_inv x := by
    apply Prod.ext
    · exact splitMap_root C a x
    · apply Subtype.ext
      funext v
      change unsplitFun C a (splitMap C a x) v = x.2.val v
      unfold unsplitFun
      rw [splitMap_root]
      change splitFun C a x.1 x.2.val (decode a (labels C a x.1) v) = _
      rw [splitFun, ite_eq_right (decode_ne_root _ _ _), encode_decode]
  right_inv d := by
    apply Subtype.ext
    funext u
    change splitFun C a (d.val (root a)) (unsplitFun C a d) u = d.val u
    by_cases hu : u = root a
    · simp [splitFun, hu]
    · rw [splitFun, ite_eq_right hu, unsplitFun, decode_encode _ _ _ hu]

theorem split_continuous [TopologicalSpace K] (hC : ∀ i, IsClopen (C i)) :
    Continuous (splitMap C a) := by
  change Continuous (fun x : K × Space C => (⟨splitFun C a x.1 x.2.val, _⟩ :
    {d : Row ι → K // Valid C d}))
  apply Continuous.subtype_mk
  apply continuous_pi
  intro u
  by_cases hu : u = root a
  · simpa [splitFun, hu] using (continuous_fst : Continuous (Prod.fst : K × Space C → K))
  · simp only [splitFun, ite_eq_right hu]
    rw [continuous_iff_continuousAt]
    intro x
    have he : (fun w => encode a (labels C a w) u) =ᶠ[𝓝 x.1]
        (fun _ => encode a (labels C a x.1) u) :=
      encode_eventually a C hC x.1 u
    have h := he.comp_tendsto (continuousAt_fst : ContinuousAt Prod.fst x)
    apply (((continuous_apply (encode a (labels C a x.1) u)).comp continuous_subtypeVal).comp
      continuous_snd).continuousAt.congr
    filter_upwards [h] with w hw
    change encode a (labels C a w.1) u = encode a (labels C a x.1) u at hw
    rw [hw]; rfl

/-- Each root coordinate exhibits the compact space as a product. -/
def splitHomeo [TopologicalSpace K] [CompactSpace K] [T2Space K] (hC : ∀ i, IsClopen (C i)) :
    K × Space C ≃ₜ Space C := by
  letI : CompactSpace (Space C) := space_compact C hC
  exact Continuous.homeoOfEquivCompactToT2 (f := splitEquiv C a) (split_continuous C a hC)

end Space


theorem pi_zeroDim {ι : Type} {Y : ι → Type} [∀ i, TopologicalSpace (Y i)]
    [∀ i, ZeroDimensionalSpace (Y i)] : ZeroDimensionalSpace (∀ i, Y i) := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis ?_
    (isTopologicalBasis_pi fun _ => isTopologicalBasis_isClopen)
  rintro _ ⟨s, I, hs, rfl⟩
  rw [Set.pi_def]
  exact isClopen_biInter_finset fun i hi => (hs i hi).preimage (continuous_apply i)

/-- Subspaces of zero-dimensional spaces are zero-dimensional. -/
public theorem sub_zeroDim {X : Type} [TopologicalSpace X] [ZeroDimensionalSpace X]
    (S : Set X) : ZeroDimensionalSpace S := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis ?_
    (IsInducing.isTopologicalBasis IsInducing.subtypeVal isTopologicalBasis_isClopen)
  rintro _ ⟨U,hU,rfl⟩
  exact hU.preimage continuous_subtypeVal

/-- A small bundled nonempty zero-dimensional compact Hausdorff space. -/
structure ZCompact where
  carrier : Type
  topology : TopologicalSpace carrier
  nonempty : Nonempty carrier
  compact : CompactSpace carrier
  hausdorff : T2Space carrier
  zeroDim : ZeroDimensionalSpace carrier

namespace ZCompact
instance : CoeSort ZCompact Type := ⟨carrier⟩
instance (X : ZCompact) : TopologicalSpace X := X.topology
instance (X : ZCompact) : Nonempty X := X.nonempty
instance (X : ZCompact) : CompactSpace X := X.compact
instance (X : ZCompact) : T2Space X := X.hausdorff
instance (X : ZCompact) : ZeroDimensionalSpace X := X.zeroDim

def product {ι : Type} (Y : ι → ZCompact) : ZCompact :=
  ⟨∀ i, Y i, inferInstance, inferInstance, inferInstance, inferInstance, pi_zeroDim⟩

def Clopens (X : ZCompact) (p : X) := {U : Set X // IsClopen U ∧ p ∉ U}

instance (X : ZCompact) (p : X) : LinearOrder (Clopens X p) :=
  (exists_wellFoundedLT (Clopens X p)).choose

instance (X : ZCompact) (p : X) : WellFoundedLT (Clopens X p) :=
  (exists_wellFoundedLT (Clopens X p)).choose_spec

def C (X : ZCompact) (p : X) : Clopens X p → Set X := Subtype.val

theorem clopens_cover (X : ZCompact) (p : X) (x : X)
    (h : ∀ i : Clopens X p, x ∉ C X p i) : x = p := by
  by_contra hn
  obtain ⟨U, hc, hx, hU⟩ := exists_isClopen_mem_of_isOpen
    (isOpen_compl_singleton (x := p)) (show x ∈ ({p}ᶜ : Set X) from hn)
  exact h ⟨U, hc, fun hp => hU hp rfl⟩ hx

/-- The pointed splitting space for X and p. -/
def D (X : ZCompact) (p : X) : ZCompact := by
  let _ : ZeroDimensionalSpace (Row (Clopens X p) → X) := pi_zeroDim
  exact ⟨Space (C X p), inferInstance,
    ⟨constantPoint (C X p) p (fun i => i.property.2)⟩,
    space_compact _ (fun i => i.property.1), inferInstance,
    sub_zeroDim {d | Valid (C X p) d}⟩

/-- Every point of D admits a splitting homeomorphism with first coordinate p. -/
theorem pointed_split (X : ZCompact) (p : X) (d : D X p) :
    ∃ e : D X p ≃ₜ X × D X p, (e d).1 = p := by
  obtain ⟨a, ha⟩ := root_hit (C X p) p (clopens_cover X p) d
  let e := splitHomeo (C X p) a (fun i => i.property.1)
  refine ⟨e.symm, ?_⟩
  have he := splitMap_root (C X p) a (e.symm d)
  change (e (e.symm d)).val (Row.root a) = _ at he
  calc
    (e.symm d).1 = (e (e.symm d)).val (Row.root a) := he.symm
    _ = (d : Space (C X p)).val (Row.root a) :=
      congrArg (fun t => t.val (Row.root a)) (e.apply_symm_apply d)
    _ = p := ha

def level (X : ZCompact) : ℕ → ZCompact
  | 0 => X
  | n+1 => product (fun p : level X n => D (level X n) p)

def H (X : ZCompact) : ZCompact :=
  product (fun n : ℕ => product (fun _ : ℕ => level X n))

def M (X : ZCompact) : ZCompact :=
  product (fun n : ℕ => product (fun _ : ℕ => product (fun _ : level X n => level X n)))

def mark (X : ZCompact) : M X := fun _ _ p => p

end ZCompact

/-- Distribute a product of binary products. -/
def piPairs {ι : Type} (Y Z : ι → Type) [∀ i, TopologicalSpace (Y i)]
    [∀ i, TopologicalSpace (Z i)] :
    (∀ i, Y i × Z i) ≃ₜ (∀ i, Y i) × (∀ i, Z i) where
  toFun f := (fun i => (f i).1, fun i => (f i).2)
  invFun f i := (f.1 i, f.2 i)
  left_inv f := by funext i; rfl
  right_inv := fun _ => rfl
  continuous_toFun := (continuous_pi fun i => (continuous_apply i).fst).prodMk
    (continuous_pi fun i => (continuous_apply i).snd)
  continuous_invFun := continuous_pi fun i =>
    ((continuous_apply i).comp continuous_fst).prodMk ((continuous_apply i).comp continuous_snd)

/-- Separate the initial level from the later levels of a sequence of products. -/
def natHeadTail (Y : ℕ → Type) [∀ i, TopologicalSpace (Y i)] :
    (∀ n, Y n) ≃ₜ Y 0 × (∀ n, Y (n+1)) where
  toFun f := (f 0, fun n => f (n+1))
  invFun f n := match n with
    | 0 => f.1
    | n+1 => f.2 n
  left_inv f := by funext n; cases n <;> rfl
  right_inv f := rfl
  continuous_toFun := (continuous_apply 0).prodMk (continuous_pi fun n => continuous_apply (n+1))
  continuous_invFun := continuous_pi fun n => by
    cases n with
    | zero => exact continuous_fst
    | succ n => exact (continuous_apply n).comp continuous_snd

namespace ZCompact

/-- Split the tail of H, taking a marked copy of each point at each level. -/
def splitTail (X : ZCompact) (x : H X) :
    {e : H X ≃ₜ M X × H X // (e x).1 = mark X} := by
  choose f hf using fun (n m : ℕ) (p : level X n) =>
    pointed_split (level X n) p (x (n+1) m p)
  let g : (∀ n : ℕ, ℕ → level X (n+1)) ≃ₜ
      (∀ n : ℕ, ℕ → ∀ p : level X n, level X n) × (∀ n : ℕ, ℕ → level X (n+1)) :=
    (Homeomorph.piCongrRight fun n =>
      (Homeomorph.piCongrRight fun m =>
        (Homeomorph.piCongrRight (f n m)).trans (piPairs _ _)).trans (piPairs _ _)).trans
      (piPairs _ _)
  let e := natHeadTail (fun n => ℕ → level X n)
  let s : H X ≃ₜ M X × H X :=
    e.trans (((Homeomorph.refl _).prodCongr g).trans
      ((Homeomorph.prodComm _ _).trans
      ((Homeomorph.prodAssoc _ _ _).trans
      ((Homeomorph.refl _).prodCongr
        ((Homeomorph.prodComm _ _).trans e.symm)))))
  refine ⟨s, ?_⟩
  funext n m p
  exact hf n m p



/-- Countably many copies of each point can absorb any additional countable sequence. -/
def enumeration {K : Type} (y : ℕ → K) (p : K) : ℕ ≃ ℕ ⊕ {m : ℕ // y m = p} :=
  nonempty_equiv_of_countable.some

def absorbSequence {K : Type} [TopologicalSpace K] (y : ℕ → K) :
    ((ℕ → K → K) × (ℕ → K)) ≃ₜ (ℕ → K → K) where
  toFun t m p := match enumeration y p m with
    | .inl k => t.1 k p
    | .inr k => t.2 k.val
  invFun t := (fun k p => t ((enumeration y p).symm (.inl k)) p,
    fun k => t ((enumeration y (y k)).symm (.inr ⟨k,rfl⟩)) (y k))
  left_inv t := by ext <;> simp
  right_inv t := by
    funext m p
    dsimp
    generalize he : enumeration y p m = j
    cases j with
    | inl k =>
      have h := (enumeration y p).symm_apply_apply m
      rw [he] at h
      dsimp; rw [h]
    | inr k =>
      obtain ⟨k,hk⟩ := k
      subst p
      have h := (enumeration y (y k)).symm_apply_apply m
      rw [he] at h
      dsimp; rw [h]
  continuous_toFun := continuous_pi fun m => continuous_pi fun p => by
    generalize he : enumeration y p m = k
    cases k with
    | inl k => exact (continuous_apply p).comp ((continuous_apply k).comp continuous_fst)
    | inr k => exact (continuous_apply k.val).comp continuous_snd
  continuous_invFun := (continuous_pi fun k => continuous_pi fun p =>
    (continuous_apply p).comp (continuous_apply _)).prodMk
    (continuous_pi fun k => (continuous_apply (y k)).comp (continuous_apply _))

theorem absorbSequence_mark {K : Type} [TopologicalSpace K] (y : ℕ → K) :
    absorbSequence y (fun _ p => p, y) = fun _ p => p := by
  funext m p
  change (match enumeration y p m with
    | .inl k => p
    | .inr k => y k.val) = p
  split
  · rfl
  · rename_i k h
    exact k.property

/-- Absorb any point of H into the canonical marked point of M. -/
def absorb (X : ZCompact) (y : H X) : M X × H X ≃ₜ M X :=
  (piPairs _ _).symm.trans (Homeomorph.piCongrRight fun n => absorbSequence (y n))

theorem absorb_mark (X : ZCompact) (y : H X) : absorb X y (mark X, y) = mark X := by
  funext n
  exact absorbSequence_mark (y n)

/-- H admits a homeomorphism onto M taking any specified point to the same mark. -/
def moveToMark (X : ZCompact) (x : H X) : {e : H X ≃ₜ M X // e x = mark X} := by
  let s := splitTail X x
  refine ⟨s.val.trans (absorb X (s.val x).2), ?_⟩
  change absorb X (s.val x).2 (s.val x) = mark X
  have h : s.val x = (mark X, (s.val x).2) := Prod.ext s.property rfl
  conv_lhs => rw [h]
  exact absorb_mark X _

theorem homogeneous_H (X : ZCompact) (x y : H X) :
    ∃ e : H X ≃ₜ H X, e x = y := by
  let a := moveToMark X x
  let b := moveToMark X y
  refine ⟨a.val.trans b.val.symm, ?_⟩
  have h : a.val x = b.val y := a.property.trans b.property.symm
  change b.val.symm (a.val x) = y
  rw [h, Homeomorph.symm_apply_apply]

/-- Shift an additional copy of X into the countably many level-zero factors. -/
def absorbInitial (X : ZCompact) : X × H X ≃ₜ H X :=
  let e := natHeadTail (fun n => ℕ → level X n)
  (((Homeomorph.refl X).prodCongr e).trans
    ((Homeomorph.prodAssoc _ _ _).symm.trans
      ((natHeadTail (fun _ => X)).symm.prodCongr (Homeomorph.refl _)))).trans e.symm

/-- Every nonempty zero-dimensional compact Hausdorff space is a direct factor of a
nonempty homogeneous zero-dimensional compact Hausdorff space. -/
theorem homogeneous_factor (X : ZCompact) :
    ∃ (Y : ZCompact), ∀ x y : X × Y, ∃ e : X × Y ≃ₜ X × Y, e x = y := by
  let e := absorbInitial X
  refine ⟨H X, fun x y => ?_⟩
  obtain ⟨g, hg⟩ := homogeneous_H X (e x) (e y)
  refine ⟨(e.trans g).trans e.symm, ?_⟩
  change e.symm (g (e x)) = y
  rw [hg, Homeomorph.symm_apply_apply]

end ZCompact

/-- Every nonempty zero-dimensional compact Hausdorff space X admits a nonempty
zero-dimensional compact Hausdorff cofactor Y such that X × Y is homogeneous. -/
public theorem exists_homogeneous_product (X : Type) [TopologicalSpace X] [Nonempty X]
    [CompactSpace X] [T2Space X] [ZeroDimensionalSpace X] :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Nonempty Y ∧ CompactSpace Y ∧ T2Space Y ∧
      ZeroDimensionalSpace Y ∧ (∀ x y : X × Y, ∃ e : X × Y ≃ₜ X × Y, e x = y) := by
  let B : ZCompact :=
    ⟨X, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance⟩
  obtain ⟨Y, h⟩ := ZCompact.homogeneous_factor B
  exact ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, h⟩



end TopologyByExample.HomogeneousExtension
