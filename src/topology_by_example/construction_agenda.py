"""Lazy fair construction scheduling and full-information antichain indexing.

The scheduler knows only stable integer state IDs, operator arities and activity.
Each state owns its unary jobs and the ordered binary pairs whose larger ID is
that state. Unary jobs come first; binary operators alternate for each ordered
pair, so later operators do not wait through every earlier operator's pairs.
A round-robin queue contains one cursor per unfinished active owner, not one
entry per pair. New owners join the same queue immediately.

Dominance is inclusion of *all* established signed literals and side conditions.
Its soundness requires the caller's fixed, monotone deduction calculus; this
module does not decide which mathematical facts may be trusted.
"""
from __future__ import annotations

from bisect import bisect_left
from collections import deque
from collections.abc import Iterable, Mapping
from dataclasses import dataclass
from types import MappingProxyType


AGENDA_VERSION = 2


def _natural(value, name):
    if type(value) is not int or value < 0:
        raise ValueError(f'{name} must be a nonnegative integer')
    return value


def _bits(mask):
    while mask:
        bit = mask & -mask
        yield bit
        mask ^= bit


@dataclass(frozen=True)
class Admission:
    """A candidate is covered by a current state, or accepted and retires subsets."""

    accepted: bool
    dominator: int | None = None
    retired: tuple[int, ...] = ()


class StateAntichain:
    """Active full-information states, indexed by their individual literal bits.

    Superset queries start with the rarest required bit's posting list and test
    full masks. Exact matches have a direct lookup. Subsets are examined only
    when inserting a genuinely new maximal state, using cardinality buckets.
    Retired IDs never return; accepted IDs must increase, but may have holes.
    """

    def __init__(self, states: Mapping[int, int] | None = None):
        self._states: dict[int, int] = {}
        self._exact: dict[int, int] = {}
        self._postings: dict[int, set[int]] = {}
        self._sizes: dict[int, set[int]] = {}
        self._last_id = -1
        if states is not None:
            for state_id, mask in states.items():
                _natural(state_id, 'state ID')
                _natural(mask, 'state bits')
            for state_id, mask in sorted(states.items()):
                admission = self.insert(state_id, mask)
                if not admission.accepted or admission.retired:
                    raise ValueError('restored active states are not an antichain')

    @property
    def active(self) -> Mapping[int, int]:
        """Read-only active ID-to-mask map; retired masks need not remain in memory."""
        return MappingProxyType(self._states)

    def dominator(self, mask: int) -> int | None:
        """The least active ID whose full state contains the candidate state."""
        _natural(mask, 'state bits')
        if mask in self._exact:
            return self._exact[mask]
        if not mask:
            return min(self._states, default=None)
        postings = []
        for bit in _bits(mask):
            posting = self._postings.get(bit)
            if not posting:
                return None
            postings.append(posting)
        candidates = min(postings, key=len)
        return min((i for i in candidates if mask & ~self._states[i] == 0), default=None)

    def insert(self, state_id: int, mask: int) -> Admission:
        """Admit a new maximal state, atomically retiring all active subsets.

        A rejected candidate consumes no ID, so the same proposed next ID can
        be reused. The returned retired IDs are sorted for deterministic replay.
        """
        _natural(state_id, 'state ID')
        _natural(mask, 'state bits')
        if state_id <= self._last_id:
            raise ValueError('accepted state IDs must increase')
        covering = self.dominator(mask)
        if covering is not None:
            return Admission(False, covering)
        size = mask.bit_count()
        retired = tuple(sorted(i for count, ids in self._sizes.items() if count <= size
                               for i in ids if self._states[i] & ~mask == 0))
        for i in retired:
            previous = self._states.pop(i)
            del self._exact[previous]
            bucket = self._sizes[previous.bit_count()]
            bucket.remove(i)
            if not bucket:
                del self._sizes[previous.bit_count()]
            for bit in _bits(previous):
                posting = self._postings[bit]
                posting.remove(i)
                if not posting:
                    del self._postings[bit]
        self._states[state_id] = mask
        self._exact[mask] = state_id
        self._sizes.setdefault(size, set()).add(state_id)
        for bit in _bits(mask):
            self._postings.setdefault(bit, set()).add(state_id)
        self._last_id = state_id
        return Admission(True, retired=retired)


@dataclass(frozen=True)
class Job:
    """One operator application, with argument IDs in their actual order."""

    operator: str
    args: tuple[int, ...]

    @property
    def arguments(self) -> tuple[int, ...]:
        """The ordered argument IDs (descriptive alias used by the search driver)."""
        return self.args


def _operators(operators):
    try:
        entries = iter(operators)
    except TypeError:
        raise ValueError("operators must be an iterable of (name, arity) pairs") from None
    result = []
    for entry in entries:
        if not isinstance(entry, (tuple, list)) or len(entry) != 2:
            raise ValueError('operators must be (name, arity) pairs')
        name, arity = entry
        if not isinstance(name, str) or not name or type(arity) is not int or arity not in (1, 2):
            raise ValueError('operators need distinct names and arity one or two')
        result.append((name, arity))
    if len({name for name, _ in result}) != len(result):
        raise ValueError('operator names must be distinct')
    # Cheap unary consequences should be exposed before an owner's potentially
    # long binary streams, including when its ID is large on a resumed search.
    return tuple(sorted(result, key=lambda operator: (operator[1], operator[0])))


class FairAgenda:
    """Round-robin cursor streams over an append-only ID space.

    ``peek`` leases one job without acknowledging it. The caller may append a
    result and deactivate dominated inputs before ``complete`` acknowledges that
    same job. A held job stays held until completion; deactivation affects future
    scheduling. Checkpointing an uncompleted active stream replays its job safely.

    Cursor snapshots are scheduling data, not closure certificates. Restore checks
    structural consistency; the caller must establish the trust of an exhaustion
    claim independently of a supplied completed cursor.
    """

    def __init__(self, operators: Iterable[tuple[str, int]]):
        self.operators = _operators(operators)
        self._unary = tuple(name for name, arity in self.operators if arity == 1)
        self._binary = tuple(name for name, arity in self.operators if arity == 2)
        self._cursors: list[int] = []
        self._active: set[int] = set()
        self._ordered_active: list[int] = []
        self._queue: deque[int] = deque()
        self._pending: tuple[int, int, Job] | None = None
        self._completed = 0
        self._passed = 0

    @property
    def node_count(self) -> int:
        return len(self._cursors)

    @property
    def active_ids(self) -> frozenset[int]:
        return frozenset(self._active)

    def _total(self, owner):
        return len(self._unary) + len(self._binary) * (2 * owner + 1)

    def append(self, active: bool = True) -> int:
        """Append one stable ID and, if active, enqueue its lazy stream."""
        if type(active) is not bool:
            raise ValueError('active must be a boolean')
        state_id = len(self._cursors)
        total = self._total(state_id)
        self._cursors.append(0 if active else total)
        if active:
            self._active.add(state_id)
            self._ordered_active.append(state_id)
            if total:
                self._queue.append(state_id)
        else:
            self._passed += total
        return state_id

    def deactivate(self, state_ids: Iterable[int]) -> None:
        """Retire IDs permanently without invalidating an already leased job."""
        ids = tuple(state_ids)
        for state_id in ids:
            _natural(state_id, 'state ID')
            if state_id >= self.node_count:
                raise ValueError('state ID is outside the agenda')
        for state_id in ids:
            if state_id not in self._active:
                continue
            self._active.remove(state_id)
            self._ordered_active.pop(bisect_left(self._ordered_active, state_id))
            total = self._total(state_id)
            self._passed += total - self._cursors[state_id]
            self._cursors[state_id] = total

    def _next_job(self, owner):
        """Interleave binary operators and jump entire inactive partner spans.

        After the unary prefix, the cursor enumerates ordered pairs first and
        operators second. Pair positions ``2*j`` and ``2*j+1`` are ``(owner,j)``
        and ``(j,owner)``; the last position ``2*owner`` is the diagonal once.
        """
        position = self._cursors[owner]
        unary_count, binary_count = len(self._unary), len(self._binary)
        if position < unary_count:
            return position, Job(self._unary[position], (owner,))
        total = self._total(owner)
        if position >= total:
            return total, None
        pair, operator_index = divmod(position - unary_count, binary_count)
        partner = pair // 2
        index = bisect_left(self._ordered_active, partner)
        if index == len(self._ordered_active) or self._ordered_active[index] > owner:
            return total, None
        following = self._ordered_active[index]
        if following != partner:
            pair, operator_index = 2 * following, 0
        args = (following, owner) if pair % 2 else (owner, following)
        cursor = unary_count + pair * binary_count + operator_index
        return cursor, Job(self._binary[operator_index], args)

    def peek(self) -> Job | None:
        """Lease the next live job; repeated calls return the same job."""
        if self._pending is not None:
            return self._pending[2]
        while self._queue:
            owner = self._queue[0]
            if owner not in self._active:
                self._queue.popleft()
                continue
            cursor, job = self._next_job(owner)
            self._passed += cursor - self._cursors[owner]
            self._cursors[owner] = cursor
            if job is None:
                self._queue.popleft()
                continue
            self._pending = owner, cursor, job
            return job
        return None

    def complete(self) -> None:
        """Acknowledge the leased job and give other owners their next turn."""
        if self._pending is None:
            raise ValueError('no peeked job to complete')
        owner, cursor, _ = self._pending
        if not self._queue or self._queue[0] != owner:
            raise RuntimeError('agenda lease no longer matches its owner')
        self._queue.popleft()
        if owner in self._active:
            self._cursors[owner] = cursor + 1
            self._passed += 1
            if self._cursors[owner] < self._total(owner):
                self._queue.append(owner)
        self._completed += 1
        self._pending = None

    def progress(self) -> dict[str, int]:
        """Counts without scanning or allocating binary jobs.

        Remaining positions are an upper bound: some positions may mention
        partners retired since their owner last ran and will be jumped later.
        """
        count = self.node_count
        unary, binary = len(self._unary), len(self._binary)
        total = unary * count + binary * count * count
        return {'nodes': count, 'active_states': len(self._active),
                'pending_streams': sum(self._cursors[i] < self._total(i) for i in self._active),
                'completed_jobs': self._completed, 'positions_passed': self._passed,
                'remaining_upper_bound': total - self._passed}

    def snapshot(self) -> dict:
        """JSON-compatible cursors and round-robin order; no quadratic work list."""
        return {'version': AGENDA_VERSION, 'operators': [list(op) for op in self.operators],
                'node_count': self.node_count, 'active_ids': sorted(self._active),
                'cursors': list(self._cursors),
                'queue': [i for i in self._queue if i in self._active],
                'completed_jobs': self._completed}

    @classmethod
    def restore(cls, data: dict, *, operators, node_count: int, active_ids: Iterable[int]):
        """Validate a snapshot against the caller's independently replayed states."""
        if (not isinstance(data, dict) or type(data.get('version')) is not int
                or data['version'] != AGENDA_VERSION):
            raise ValueError('unsupported agenda snapshot')
        expected_keys = {'version', 'operators', 'node_count', 'active_ids', 'cursors',
                         'queue', 'completed_jobs'}
        if set(data) != expected_keys:
            raise ValueError('invalid agenda snapshot fields')
        agenda = cls(operators)
        if _operators(data['operators']) != agenda.operators:
            raise ValueError('agenda operators differ')
        _natural(node_count, 'node count')
        if _natural(data['node_count'], 'snapshot node count') != node_count:
            raise ValueError('agenda node count differs')
        expected_active = tuple(active_ids)
        for i in expected_active:
            _natural(i, 'active state ID')
            if i >= node_count:
                raise ValueError('active state ID is outside the agenda')
        if len(set(expected_active)) != len(expected_active):
            raise ValueError('duplicate active state ID')
        stored_active = data['active_ids']
        if not isinstance(stored_active, list):
            raise ValueError('agenda active IDs must be a list')
        for i in stored_active:
            _natural(i, 'active state ID')
        if stored_active != sorted(set(expected_active)):
            raise ValueError('agenda active IDs differ')
        cursors, queue = data['cursors'], data['queue']
        if not isinstance(cursors, list) or len(cursors) != node_count or not isinstance(queue, list):
            raise ValueError('invalid agenda cursor or queue shape')
        active = set(expected_active)
        for i, cursor in enumerate(cursors):
            _natural(cursor, 'agenda cursor')
            if cursor > agenda._total(i) or (i not in active and cursor != agenda._total(i)):
                raise ValueError('invalid agenda cursor')
        for i in queue:
            _natural(i, 'queued state ID')
        unfinished = {i for i in active if cursors[i] < agenda._total(i)}
        if len(queue) != len(set(queue)) or set(queue) != unfinished:
            raise ValueError('agenda queue does not contain exactly the unfinished active streams')
        completed = _natural(data['completed_jobs'], 'completed job count')
        passed = sum(cursors)
        if completed > passed:
            raise ValueError('completed job count exceeds passed positions')
        agenda._cursors = list(cursors)
        agenda._active = active
        agenda._ordered_active = sorted(active)
        agenda._queue = deque(queue)
        agenda._completed, agenda._passed = completed, passed
        return agenda
